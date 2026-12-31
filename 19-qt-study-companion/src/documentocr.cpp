#include "documentocr.h"

#include <QByteArray>
#include <QCoreApplication>
#include <QDir>
#include <QElapsedTimer>
#include <QSize>
#include <QThread>

#include <algorithm>
#include <array>
#include <limits>
#include <utility>

#if defined(Q_OS_WIN) && defined(_MSC_VER) && __has_include(<winrt/Windows.Media.Ocr.h>)
#define STUDY_COMPANION_WINRT_OCR 1
#include <wincodec.h>
#include <winrt/Windows.Foundation.h>
#include <winrt/Windows.Foundation.Collections.h>
#include <winrt/Windows.Globalization.h>
#include <winrt/Windows.Graphics.Imaging.h>
#include <winrt/Windows.Media.Ocr.h>
#include <winrt/Windows.Storage.Streams.h>
#endif

namespace
{
QString tr(const char *message) { return QCoreApplication::translate("DocumentOcr", message); }

#ifdef STUDY_COMPANION_WINRT_OCR
using winrt::Windows::Media::Ocr::OcrEngine;

class OcrApartment
{
public:
    OcrApartment() { winrt::init_apartment(winrt::apartment_type::multi_threaded); }
    ~OcrApartment() { winrt::uninit_apartment(); }
};

struct OcrContext {
    OcrContext()
    {
        winrt::check_hresult(CoCreateInstance(CLSID_WICImagingFactory, nullptr, CLSCTX_INPROC_SERVER,
                                              IID_PPV_ARGS(factory.put())));
    }

    OcrApartment apartment;
    OcrEngine engine = OcrEngine::TryCreateFromUserProfileLanguages();
    winrt::com_ptr<IWICImagingFactory> factory;
};

bool cjk(QChar ch)
{
    return ch.script() == QChar::Script_Han || ch.script() == QChar::Script_Hiragana
        || ch.script() == QChar::Script_Katakana;
}

QString layoutText(const winrt::Windows::Media::Ocr::OcrResult &result)
{
    using winrt::Windows::Foundation::Rect;
    struct Word { QString text; Rect bounds; };
    struct Line { QString text; QList<Word> words; float left; float top; float bottom; float right; };
    constexpr auto maximum = (std::numeric_limits<float>::max)();
    QList<Line> lines;
    QList<float> advances, heights;
    float margin = maximum;
    for (const auto &source : result.Lines()) {
        const auto recognized = source.Text();
        Line line{QString::fromWCharArray(recognized.c_str(), recognized.size()), {}, maximum, maximum, 0, 0};
        for (const auto &word : source.Words()) {
            const auto value = word.Text();
            const auto bounds = word.BoundingRect();
            if (value.empty() || !(bounds.Width > 0) || !(bounds.Height > 0))
                continue;
            auto text = QString::fromWCharArray(value.c_str(), value.size());
            advances.append(bounds.Width / (float(text.size()) * (cjk(text.front()) ? 2.0f : 1.0f)));
            heights.append(bounds.Height);
            line.left = qMin(line.left, bounds.X);
            line.top = qMin(line.top, bounds.Y);
            line.bottom = qMax(line.bottom, bounds.Y + bounds.Height);
            line.right = qMax(line.right, bounds.X + bounds.Width);
            line.words.append({std::move(text), bounds});
        }
        margin = qMin(margin, line.left);
        lines.append(std::move(line));
    }
    const auto median = [](QList<float> &values) {
        if (values.isEmpty())
            return 1.0f;
        auto center = values.begin() + values.size() / 2;
        std::nth_element(values.begin(), center, values.end());
        return qMax(1.0f, *center);
    };
    const float advance = median(advances);
    const float height = median(heights);
    const auto cells = [](QStringView text) {
        return int(text.size() + std::count_if(text.begin(), text.end(), cjk));
    };
    QStringList rendered;
    float previousTop = 0;
    float previousBottom = 0;
    float previousRight = 0;
    for (const auto &line : std::as_const(lines)) {
        if (line.words.isEmpty()) {
            rendered.append(line.text);
            previousBottom = 0;
            continue;
        }
        const bool joinPrevious = previousBottom > 0 && !rendered.isEmpty()
            && qAbs(line.top - previousTop) < height * 0.35f && line.left - previousRight > advance * 2.75f;
        if (previousBottom > 0 && line.top - previousBottom > height * 0.9f)
            rendered.append(QString());
        previousTop = line.top;
        previousBottom = line.bottom;
        previousRight = line.right;
        const int column = qBound(0, qRound((line.left - margin) / advance), 120);
        QString row(column, u' ');
        const auto &first = line.words.first();
        const auto start = line.text.indexOf(first.text);
        qsizetype position = start < 0 ? -1 : start + first.text.size();
        row += first.text;
        // Keep OCR punctuation and ordinary word boundaries. Use geometry
        // for large gaps and tightly spaced adjacent CJK glyphs.
        for (qsizetype i = 1; i < line.words.size() && position >= 0; ++i) {
            const auto &previous = line.words.at(i - 1);
            const auto &word = line.words.at(i);
            const auto next = line.text.indexOf(word.text, position);
            if (next < 0) {
                position = -1;
                break;
            }
            const auto separator = QStringView(line.text).mid(position, next - position);
            const float gap = word.bounds.X - previous.bounds.X - previous.bounds.Width;
            const bool spacesOnly = std::all_of(separator.begin(), separator.end(), [](QChar ch) { return ch.isSpace(); });
            if (spacesOnly && gap > advance * 2.75f) {
                const int column = qBound(0, qRound((word.bounds.X - margin) / advance), 240);
                row += QString(qMax(2, column - cells(row)), u' ');
            } else if (!spacesOnly || gap > advance * 0.85f
                       || !cjk(previous.text.back()) || !cjk(word.text.front())) {
                row += separator;
            }
            row += word.text;
            position = next + word.text.size();
        }
        if (position < 0 || !line.text.left(start).trimmed().isEmpty())
            rendered.append(line.text);
        else {
            row += QStringView(line.text).mid(position);
            if (joinPrevious)
                rendered.last() += QString(qMax(2, column - cells(rendered.last())), u' ') + row.mid(column);
            else
                rendered.append(row);
        }
    }
    return rendered.join(u'\n');
}

void normalizeFaintScan(uint8_t *pixels, UINT size)
{
    std::array<UINT, 256> histogram{};
    for (UINT i = 0; i < size; ++i)
        ++histogram[pixels[i]];
    const auto percentile = [&histogram](UINT count) {
        int value = 0;
        for (UINT total = histogram[0]; total < count && value < 255;)
            total += histogram[++value];
        return value;
    };
    const int ink = percentile(qMax(1u, size / 400));
    const int paper = percentile(size - size / 40);
    const int range = paper - ink;
    // Leave clean pages alone. Use a bounded stretch when foreground and
    // background are both present but the scan occupies a small tonal range.
    if (range < 24 || range > 160)
        return;
    std::array<uint8_t, 256> lookup{};
    for (int value = 0; value < 256; ++value)
        lookup[value] = uint8_t(qBound(0, (value - ink) * 255 / range, 255));
    for (UINT i = 0; i < size; ++i)
        pixels[i] = lookup[pixels[i]];
}

bool hasTransparency(IWICImagingFactory &factory, IWICBitmapSource &source)
{
    WICPixelFormatGUID format;
    winrt::com_ptr<IWICComponentInfo> component;
    if (FAILED(source.GetPixelFormat(&format)) || FAILED(factory.CreateComponentInfo(format, component.put())))
        return false;
    const auto info = component.try_as<IWICPixelFormatInfo2>();
    BOOL supported = FALSE;
    return info && SUCCEEDED(info->SupportsTransparency(&supported)) && supported;
}

WICBitmapTransformOptions orientation(IWICBitmapFrameDecode &frame)
{
    winrt::com_ptr<IWICMetadataQueryReader> metadata;
    if (FAILED(frame.GetMetadataQueryReader(metadata.put())))
        return WICBitmapTransformRotate0;
    PROPVARIANT value{};
    for (const auto *key : {L"/ifd/{ushort=274}", L"/app1/ifd/{ushort=274}", L"/eXIf/ifd/{ushort=274}"}) {
        if (SUCCEEDED(metadata->GetMetadataByName(key, &value)) && value.vt == VT_UI2) {
            const auto code = value.uiVal;
            PropVariantClear(&value);
            switch (code) {
            case 2: return WICBitmapTransformFlipHorizontal;
            case 3: return WICBitmapTransformRotate180;
            case 4: return WICBitmapTransformFlipVertical;
            case 5: return WICBitmapTransformOptions(WICBitmapTransformRotate90 | WICBitmapTransformFlipHorizontal);
            case 6: return WICBitmapTransformRotate90;
            case 7: return WICBitmapTransformOptions(WICBitmapTransformRotate270 | WICBitmapTransformFlipHorizontal);
            case 8: return WICBitmapTransformRotate270;
            default: return WICBitmapTransformRotate0;
            }
        }
        PropVariantClear(&value);
    }
    return WICBitmapTransformRotate0;
}
#endif
}

DocumentOcr::Result DocumentOcr::read(const QString &file)
{
#ifdef STUDY_COMPANION_WINRT_OCR
    using namespace winrt::Windows::Graphics::Imaging;
    using winrt::Windows::Foundation::AsyncStatus;
    using winrt::Windows::Storage::Streams::Buffer;
    try {
        // Each import worker can reuse its engine and decoder factory across pages.
        thread_local const OcrContext context;
        const auto &engine = context.engine;
        const auto &factory = context.factory;
        if (!engine)
            return {{}, tr("Windows 本机 OCR 不可用。请在系统设置中安装对应语言的文字识别组件。")};
        winrt::com_ptr<IWICBitmapDecoder> decoder;
        const auto filename = QDir::toNativeSeparators(file).toStdWString();
        if (FAILED(factory->CreateDecoderFromFilename(filename.c_str(), nullptr, GENERIC_READ,
                                                      WICDecodeMetadataCacheOnDemand, decoder.put())))
            return {{}, tr("图片损坏或缺少此格式的 Windows 图像解码器。")};
        UINT count = 0;
        GUID container{};
        winrt::check_hresult(decoder->GetFrameCount(&count));
        winrt::check_hresult(decoder->GetContainerFormat(&container));
        if (count == 0 || count > 256)
            return {{}, tr("图片没有可读取的页面，或超过 256 页。")};
        if (count > 1 && container != GUID_ContainerFormatTiff)
            return {{}, tr("动画图片请将要学习的画面另存为静态图片。")};
        const int limit = int(OcrEngine::MaxImageDimension());
        QStringList pages;
        for (UINT index = 0; index < count; ++index) {
            if (QThread::currentThread()->isInterruptionRequested())
                return {{}, tr("本机 OCR 已取消或超时。")};
            winrt::com_ptr<IWICBitmapFrameDecode> frame;
            winrt::check_hresult(decoder->GetFrame(index, frame.put()));
            UINT width = 0, height = 0;
            winrt::check_hresult(frame->GetSize(&width, &height));
            constexpr quint64 pixelLimit = 80 * 1024 * 1024;
            if (width < 1 || height < 1 || quint64(width) * height > pixelLimit)
                return {{}, tr("第 %1 页像素过多或尺寸无效。请先裁剪成数张清晰的图片。").arg(index + 1)};
            winrt::com_ptr<IWICBitmapSource> source = frame.as<IWICBitmapSource>();
            if (width > UINT(limit) || height > UINT(limit)) {
                const QSize scaled = QSize(int(width), int(height)).scaled(limit, limit, Qt::KeepAspectRatio);
                winrt::com_ptr<IWICBitmapScaler> scaler;
                winrt::check_hresult(factory->CreateBitmapScaler(scaler.put()));
                winrt::check_hresult(scaler->Initialize(source.get(), qMax(1, scaled.width()),
                                                        qMax(1, scaled.height()), WICBitmapInterpolationModeFant));
                source = scaler.as<IWICBitmapSource>();
            }
            const auto transform = orientation(*frame.get());
            if (transform != WICBitmapTransformRotate0) {
                winrt::com_ptr<IWICBitmapFlipRotator> rotator;
                winrt::check_hresult(factory->CreateBitmapFlipRotator(rotator.put()));
                winrt::check_hresult(rotator->Initialize(source.get(), transform));
                source = rotator.as<IWICBitmapSource>();
            }
            winrt::com_ptr<IWICFormatConverter> gray;
            winrt::check_hresult(factory->CreateFormatConverter(gray.put()));
            const bool alpha = hasTransparency(*factory.get(), *source.get());
            const auto &pixelFormat = alpha ? GUID_WICPixelFormat32bppPBGRA : GUID_WICPixelFormat8bppGray;
            winrt::check_hresult(gray->Initialize(source.get(), pixelFormat, WICBitmapDitherTypeNone,
                                                 nullptr, 0, WICBitmapPaletteTypeCustom));
            winrt::check_hresult(gray->GetSize(&width, &height));
            const UINT size = width * height;
            Buffer bytes(size);
            bytes.Length(size);
            if (alpha) {
                QByteArray colors(qsizetype(size) * 4, Qt::Uninitialized);
                auto *pixels = reinterpret_cast<uint8_t *>(colors.data());
                winrt::check_hresult(gray->CopyPixels(nullptr, width * 4, size * 4, pixels));
                auto *out = bytes.data();
                for (UINT i = 0; i < size; ++i) {
                    const auto *p = pixels + 4 * i;
                    out[i] = uint8_t(qMin(255, (29 * p[0] + 150 * p[1] + 77 * p[2]) / 256 + 255 - p[3]));
                }
            } else {
                winrt::check_hresult(gray->CopyPixels(nullptr, width, size, bytes.data()));
            }
            normalizeFaintScan(bytes.data(), size);
            const auto bitmap = SoftwareBitmap::CreateCopyFromBuffer(bytes, BitmapPixelFormat::Gray8,
                int(width), int(height), BitmapAlphaMode::Ignore);
            const auto operation = engine.RecognizeAsync(bitmap);
            QElapsedTimer clock;
            clock.start();
            while (operation.Status() == AsyncStatus::Started) {
                if (!QThread::currentThread()->isInterruptionRequested() && clock.elapsed() <= 30000) {
                    QThread::msleep(25);
                    continue;
                }
                operation.Cancel();
                return {{}, tr("本机 OCR 已取消或超时。")};
            }
            if (operation.Status() != AsyncStatus::Completed)
                return {{}, tr("本机 OCR 未能识别第 %1 页。").arg(index + 1)};
            const QString text = layoutText(operation.GetResults());
            if (text.trimmed().isEmpty() || text.contains(u'\f'))
                return {{}, count == 1 ? tr("本机 OCR 没有识别到可复核的文字。")
                                       : tr("本机 OCR 未在第 %1 页识别到可复核的文字。").arg(index + 1)};
            pages.append(text);
        }
        return {pages, {}};
    } catch (const winrt::hresult_error &) {
        return {{}, tr("无法运行 Windows 本机 OCR。请检查文字识别语言组件和图片格式。")};
    }
#else
    Q_UNUSED(file);
    return {{}, tr("此平台未配置本机 OCR。")};
#endif
}
