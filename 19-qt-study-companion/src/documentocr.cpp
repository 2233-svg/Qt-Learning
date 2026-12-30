#include "documentocr.h"

#include <QCoreApplication>
#include <QDir>
#include <QElapsedTimer>
#include <QSize>
#include <QThread>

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
            winrt::check_hresult(gray->Initialize(source.get(), GUID_WICPixelFormat8bppGray, WICBitmapDitherTypeNone,
                                                 nullptr, 0, WICBitmapPaletteTypeCustom));
            winrt::check_hresult(gray->GetSize(&width, &height));
            const UINT size = width * height;
            Buffer bytes(size);
            bytes.Length(size);
            winrt::check_hresult(gray->CopyPixels(nullptr, width, size, bytes.data()));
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
            QStringList lines;
            for (const auto &line : operation.GetResults().Lines()) {
                const auto recognized = line.Text();
                lines.append(QString::fromWCharArray(recognized.c_str(), recognized.size()));
            }
            const QString text = lines.join(u'\n');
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
