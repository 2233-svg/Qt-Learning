#include "studycompanion.h"

#include <QBuffer>
#include <QDir>
#include <QFileInfo>
#include <QGuiApplication>
#include <QImageReader>
#include <QJsonObject>
#include <QPixmap>
#include <QSaveFile>
#include <QScreen>
#include <QTemporaryDir>
#include <QThread>
#include <QUuid>
#include <QWindow>

namespace
{
constexpr int MaxImages = 4;
constexpr int MaxSide = 1920;
constexpr qint64 MaxImageFile = 16 * 1024 * 1024;
constexpr qint64 MaxPixels = 32 * 1024 * 1024;
constexpr qsizetype MaxEncodedBytes = 6 * 1024 * 1024;
const QList<QByteArray> ImageFormats{"png", "jpeg", "jpg", "webp", "bmp"};

QString tr(const char *text) { return QCoreApplication::translate("VisionQuestion", text); }

QImage scaledForVision(QImage image)
{
    if (image.width() > MaxSide || image.height() > MaxSide)
        image = image.scaled(MaxSide, MaxSide, Qt::KeepAspectRatio, Qt::SmoothTransformation);
    return image;
}

struct VisionResult {
    QJsonArray images;
    QString error;
};

VisionResult encodeImages(const QList<QUrl> &urls)
{
    QJsonArray images;
    qsizetype total = 0;
    for (const auto &url : urls) {
        if (QThread::currentThread()->isInterruptionRequested())
            return {};
        const QFileInfo file(url.toLocalFile());
        if (!url.isLocalFile() || !file.isFile() || file.size() < 1 || file.size() > MaxImageFile)
            return {{}, tr("请选择可读的本机图片，单张最多 16 MiB。")};
        QImageReader reader(file.absoluteFilePath());
        reader.setAutoTransform(true);
        const QSize size = reader.size();
        if (!size.isValid() || qint64(size.width()) * size.height() > MaxPixels
            || !ImageFormats.contains(reader.format().toLower()))
            return {{}, tr("图片格式或尺寸不受支持。可使用 PNG、JPEG、WebP 或 BMP。")};
        if (size.width() > MaxSide || size.height() > MaxSide)
            reader.setScaledSize(size.scaled(MaxSide, MaxSide, Qt::KeepAspectRatio));
        const QImage image = scaledForVision(reader.read());
        QByteArray bytes;
        QBuffer buffer(&bytes);
        if (image.isNull() || !buffer.open(QIODevice::WriteOnly) || !image.save(&buffer, "JPEG", 88))
            return {{}, tr("无法读取或压缩图片。请检查文件或换一张图片。")};
        total += bytes.size();
        if (total > MaxEncodedBytes)
            return {{}, tr("压缩后的图片总大小超过 6 MiB。请减少图片或裁切后重试。")};
        images.append(QJsonObject{{QStringLiteral("type"), QStringLiteral("image_url")},
            {QStringLiteral("image_url"), QJsonObject{{QStringLiteral("url"),
                QStringLiteral("data:image/jpeg;base64,") + QString::fromLatin1(bytes.toBase64())}}}});
    }
    return {images, {}};
}
}

QVariantList StudyCompanion::visionScreens() const
{
    QVariantList result;
    const auto screens = QGuiApplication::screens();
    for (qsizetype index = 0; index < screens.size(); ++index) {
        const auto *screen = screens.at(index);
        const auto size = screen->size() * screen->devicePixelRatio();
        result.append(tr("屏幕 %1（%2 × %3）").arg(index + 1).arg(size.width()).arg(size.height()));
    }
    return result;
}

int StudyCompanion::visionScreenIndex(QWindow *window) const
{
    auto *screen = window ? window->screen() : QGuiApplication::primaryScreen();
    return int(QGuiApplication::screens().indexOf(screen));
}

QUrl StudyCompanion::captureVisionScreen(int screenIndex)
{
    const auto screens = QGuiApplication::screens();
    if (screenIndex < 0 || screenIndex >= screens.size() || preparingVision())
        return {};
    const auto pixels = screens.at(screenIndex)->grabWindow(0);
    if (pixels.isNull())
        return {};
    if (!m_visionScreenshots)
        m_visionScreenshots = std::make_unique<QTemporaryDir>(QDir::temp().filePath(QStringLiteral("StudyCompanion-vision-XXXXXX")));
    if (!m_visionScreenshots->isValid())
        return {};
    const auto path = m_visionScreenshots->filePath(QUuid::createUuid().toString(QUuid::Id128) + QStringLiteral(".jpg"));
    QSaveFile output(path);
    return output.open(QIODevice::WriteOnly) && scaledForVision(pixels.toImage()).save(&output, "JPEG", 92) && output.commit()
        ? QUrl::fromLocalFile(path) : QUrl();
}

void StudyCompanion::clearVisionScreenshots()
{
    if (!preparingVision())
        m_visionScreenshots.reset();
}

bool StudyCompanion::sendVisionQuestion(const QString &question, const QVariantList &images, const QString &destination)
{
    const auto text = question.trimmed();
    if (chatBlocked() || !configured() || images.isEmpty() || images.size() > MaxImages
        || text.size() > 3900 || destination != modelDestination())
        return false;
    QList<QUrl> files;
    files.reserve(images.size());
    for (const auto &image : images) {
        const auto url = image.toUrl();
        if (!url.isLocalFile())
            return false;
        files.append(url);
    }
    noteUserInteraction();
    noteChatActivity();
    const auto result = std::make_shared<VisionResult>();
    const auto endpoint = ModelClient::endpointFor(m_baseUrl);
    const auto character = m_characterId;
    const auto conversation = currentConversationKey();
    auto *worker = QThread::create([result, files] { *result = encodeImages(files); });
    m_visionThread = worker;
    worker->setParent(this);
    m_retryInput.clear();
    m_visionParts = {};
    setError({});
    connect(worker, &QThread::finished, this, [this, worker, result, endpoint, character, conversation, text] {
        const bool canceled = worker->isInterruptionRequested();
        m_visionThread = nullptr;
        worker->deleteLater();
        clearVisionScreenshots();
        if (!canceled && endpoint == ModelClient::endpointFor(m_baseUrl) && character == m_characterId
            && conversation == currentConversationKey()) {
            if (!result->error.isEmpty()) {
                setError(result->error);
            } else if (!result->images.isEmpty()) {
                const auto question = text.isEmpty() ? tr("请解释这些图片中的内容。") : text;
                send(question + tr("\n\n（附 %1 张图片）").arg(result->images.size()), true, KnowledgeRequest::None, {}, result->images);
            }
        }
        emit busyChanged();
    });
    emit busyChanged();
    worker->start();
    return true;
}
