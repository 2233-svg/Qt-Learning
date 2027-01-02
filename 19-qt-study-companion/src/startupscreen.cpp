#include "startupscreen.h"

#include <QCursor>
#include <QEasingCurve>
#include <QFile>
#include <QFileInfo>
#include <QFontMetricsF>
#include <QGuiApplication>
#include <QJsonArray>
#include <QJsonDocument>
#include <QJsonObject>
#include <QLinearGradient>
#include <QPainter>
#include <QPropertyAnimation>
#include <QRandomGenerator>
#include <QScreen>

namespace
{
constexpr int kPosterWidth = 1080;
constexpr int kPosterHeight = 1620;

QColor cream(int alpha = 255)
{
    return QColor(248, 234, 210, alpha);
}
}

QVector<StartupPoster> StartupScreen::readPosterManifest(const QString &manifestPath,
                                                         const QString &basePath)
{
    QVector<StartupPoster> posters;
    QFile file(manifestPath);
    if (!file.open(QIODevice::ReadOnly))
        return posters;
    const QJsonDocument document = QJsonDocument::fromJson(file.readAll());
    if (!document.isObject())
        return posters;
    QString prefix = basePath;
    if (!prefix.endsWith(u'/'))
        prefix.append(u'/');
    const QJsonArray entries = document.object().value(QStringLiteral("posters")).toArray();
    for (const QJsonValue &value : entries) {
        const QJsonObject entry = value.toObject();
        const QString id = entry.value(QStringLiteral("id")).toString().trimmed();
        const QString fileName = entry.value(QStringLiteral("file")).toString().trimmed();
        if (id.isEmpty() || fileName.isEmpty() || QFileInfo(fileName).fileName() != fileName
            || !fileName.endsWith(QStringLiteral(".jpg"), Qt::CaseInsensitive))
            continue;
        const QString path = prefix + fileName;
        if (!QFile::exists(path))
            continue;
        posters.append(StartupPoster{
            id,
            entry.value(QStringLiteral("character")).toString(id),
            entry.value(QStringLiteral("name")).toString(),
            fileName,
            path,
        });
    }
    return posters;
}

QVector<StartupPoster> StartupScreen::availablePosters()
{
    return readPosterManifest(QStringLiteral(":/assets/startup-posters/startup-posters.json"),
                              QStringLiteral(":/assets/startup-posters/"));
}

StartupScreen::StartupScreen(QWidget *parent)
    : QWidget(parent)
    , m_stage(tr("正在准备学习空间"))
{
    initializeWindow();
    const QVector<StartupPoster> posters = availablePosters();
    const int selected = posters.isEmpty() ? -1
                                            : QRandomGenerator::global()->bounded(posters.size());
    choosePoster(posters, selected);
}

StartupScreen::StartupScreen(const QVector<StartupPoster> &posters, int selectedIndex,
                             QWidget *parent)
    : QWidget(parent)
    , m_stage(tr("正在准备学习空间"))
{
    initializeWindow();
    choosePoster(posters, selectedIndex);
}

StartupScreen::~StartupScreen() = default;

void StartupScreen::initializeWindow()
{
    setWindowFlags(Qt::SplashScreen | Qt::FramelessWindowHint | Qt::WindowStaysOnTopHint
                   | Qt::WindowDoesNotAcceptFocus);
    setAttribute(Qt::WA_ShowWithoutActivating);
    setAttribute(Qt::WA_QuitOnClose, false);
    setFocusPolicy(Qt::NoFocus);
    setWindowTitle(QStringLiteral("Study Companion"));

    QScreen *target = QGuiApplication::screenAt(QCursor::pos());
    if (!target)
        target = QGuiApplication::primaryScreen();
    const QRect area = target ? target->availableGeometry() : QRect(0, 0, 1280, 720);
    int targetHeight = qBound(420, qRound(area.height() * 0.86), 820);
    int targetWidth = qRound(targetHeight * double(kPosterWidth) / double(kPosterHeight));
    if (targetWidth > qRound(area.width() * 0.92)) {
        targetWidth = qRound(area.width() * 0.92);
        targetHeight = qRound(targetWidth * double(kPosterHeight) / double(kPosterWidth));
    }
    setFixedSize(targetWidth, targetHeight);
    setGeometry(area.x() + (area.width() - targetWidth) / 2,
                area.y() + (area.height() - targetHeight) / 2, targetWidth, targetHeight);
}

void StartupScreen::choosePoster(const QVector<StartupPoster> &posters, int selectedIndex)
{
    if (posters.isEmpty())
        return;
    int start = selectedIndex;
    if (start < 0 || start >= posters.size())
        start = QRandomGenerator::global()->bounded(posters.size());
    // If a single poster cannot be decoded, try the rest before falling back
    // to the painted editorial background.
    for (int offset = 0; offset < posters.size(); ++offset) {
        const StartupPoster &poster = posters.at((start + offset) % posters.size());
        QPixmap candidate(poster.path);
        if (candidate.isNull())
            continue;
        m_poster = candidate;
        m_posterId = poster.id;
        return;
    }
}

void StartupScreen::setProgress(int percent, const QString &stage)
{
    const int bounded = qBound(0, percent, 100);
    if (bounded > m_progress)
        m_progress = bounded;
    if (!stage.isEmpty())
        m_stage = stage;
    // repaint() flushes immediately on Windows. This keeps real initialization
    // stages visible even while StudyCompanion's constructor is running before
    // the event loop starts.
    repaint();
}

void StartupScreen::finish()
{
    if (m_finishing)
        return;
    m_finishing = true;
    auto *animation = new QPropertyAnimation(this, "windowOpacity", this);
    animation->setDuration(220);
    animation->setStartValue(1.0);
    animation->setEndValue(0.0);
    animation->setEasingCurve(QEasingCurve::OutCubic);
    connect(animation, &QPropertyAnimation::finished, this, [this] { close(); });
    animation->start(QAbstractAnimation::DeleteWhenStopped);
}

void StartupScreen::paintEvent(QPaintEvent *event)
{
    Q_UNUSED(event)
    QPainter painter(this);
    painter.setRenderHints(QPainter::Antialiasing | QPainter::TextAntialiasing
                           | QPainter::SmoothPixmapTransform);

    if (!m_poster.isNull()) {
        painter.drawPixmap(rect(), m_poster);
    } else {
        QLinearGradient background(0, 0, 0, height());
        background.setColorAt(0.0, QColor(QStringLiteral("#4d3e32")));
        background.setColorAt(0.50, QColor(QStringLiteral("#a18264")));
        background.setColorAt(1.0, QColor(QStringLiteral("#372b23")));
        painter.fillRect(rect(), background);
        QFont masthead;
        masthead.setFamilies({QStringLiteral("Bodoni MT"), QStringLiteral("Georgia"),
                              QStringLiteral("Times New Roman")});
        masthead.setWeight(QFont::Black);
        masthead.setPixelSize(qRound(width() * 0.265));
        painter.setFont(masthead);
        painter.setPen(QColor(248, 233, 206, 242));
        painter.drawText(QRectF(0, height() * 0.02, width(), height() * 0.22),
                         Qt::AlignHCenter | Qt::AlignTop, QStringLiteral("STUDY"));
    }
    paintLoadingInterface(painter);
}

void StartupScreen::paintLoadingInterface(QPainter &painter) const
{
    const qreal w = width();
    const qreal h = height();
    const qreal side = qMax<qreal>(22.0, w * 0.057);

    // Darken only the reserved loading strip at the foot of the poster.
    QLinearGradient scrim(0, h * 0.83, 0, h);
    scrim.setColorAt(0.0, QColor(20, 14, 11, 0));
    scrim.setColorAt(0.48, QColor(20, 14, 11, 82));
    scrim.setColorAt(1.0, QColor(17, 12, 9, 205));
    painter.fillRect(QRectF(0, h * 0.83, w, h * 0.17), scrim);

    const qreal barHeight = qMax<qreal>(2.0, h * 0.0034);
    const qreal bottomMargin = qMax<qreal>(15.0, h * 0.027);
    const qreal barCenterY = h - bottomMargin - barHeight / 2.0;
    const qreal trackLeft = side;
    const qreal trackRight = w - side;
    const qreal trackWidth = qMax<qreal>(0.0, trackRight - trackLeft);

    QPen trackPen(QColor(247, 231, 205, 64), barHeight);
    trackPen.setCapStyle(Qt::RoundCap);
    painter.setPen(trackPen);
    painter.drawLine(QPointF(trackLeft, barCenterY), QPointF(trackRight, barCenterY));

    const qreal fillWidth = trackWidth * m_progress / 100.0;
    if (fillWidth > 0.0) {
        const qreal fillEnd = trackLeft + fillWidth;
        QLinearGradient fill(trackLeft, 0, fillEnd, 0);
        fill.setColorAt(0.0, QColor(232, 202, 153));
        fill.setColorAt(1.0, QColor(255, 242, 216));
        QPen fillPen(QBrush(fill), barHeight);
        fillPen.setCapStyle(Qt::RoundCap);
        painter.setPen(fillPen);
        painter.drawLine(QPointF(trackLeft, barCenterY),
                         QPointF(qMax(trackLeft + barHeight, fillEnd), barCenterY));

        // A restrained glint at the loading head; it carries no fake motion.
        const qreal glintX = qMin(trackRight, qMax(trackLeft, fillEnd));
        painter.setPen(Qt::NoPen);
        painter.setBrush(QColor(255, 242, 216, 54));
        const qreal haloRadius = barHeight * 2.7;
        painter.drawEllipse(QPointF(glintX, barCenterY), haloRadius, haloRadius);
        painter.setBrush(QColor(255, 246, 225, 245));
        painter.drawEllipse(QPointF(glintX, barCenterY), barHeight * 1.05, barHeight * 1.05);
    }

    QFont stageFont;
    stageFont.setFamilies({QStringLiteral("Microsoft YaHei UI"), QStringLiteral("Segoe UI"),
                           QStringLiteral("Noto Sans SC")});
    stageFont.setPixelSize(qBound(13, qRound(h * 0.0205), 17));
    stageFont.setWeight(QFont::Medium);
    QFont percentFont;
    percentFont.setFamilies({QStringLiteral("Bodoni MT"), QStringLiteral("Georgia"),
                             QStringLiteral("Times New Roman")});
    percentFont.setPixelSize(qBound(16, qRound(h * 0.029), 24));
    percentFont.setWeight(QFont::Medium);

    const QFontMetricsF stageMetrics(stageFont);
    const QFontMetricsF percentMetrics(percentFont);
    const qreal textHeight = qMax(stageMetrics.height(), percentMetrics.height());
    const qreal textGap = qMax<qreal>(9.0, h * 0.019);
    const QRectF baselineBand(side, barCenterY - textGap - textHeight, trackWidth, textHeight);

    const QString percentText = QStringLiteral("%1%").arg(m_progress);
    const qreal percentWidth = percentMetrics.horizontalAdvance(percentText);
    painter.setFont(stageFont);
    painter.setPen(cream(238));
    const QRectF stageRect(baselineBand.left(), baselineBand.top(),
                           qMax<qreal>(0.0, trackWidth - percentWidth - 18.0),
                           baselineBand.height());
    const QString stage = stageMetrics.elidedText(m_stage, Qt::ElideRight, stageRect.width());
    painter.drawText(stageRect, Qt::AlignLeft | Qt::AlignVCenter, stage);

    painter.setFont(percentFont);
    painter.setPen(cream(248));
    const QRectF percentRect(trackRight - percentWidth - 2.0, baselineBand.top(),
                             percentWidth + 4.0, baselineBand.height());
    painter.drawText(percentRect, Qt::AlignRight | Qt::AlignVCenter, percentText);
}
