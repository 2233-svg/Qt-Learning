#include "studycompanion.h"
#include "windowplacement.h"
#include <QGuiApplication>
#include <QPainterPath>
#include <QRegion>
#include <QScreen>

#ifdef Q_OS_WIN
#include <qt_windows.h>
#endif

bool StudyCompanion::desktopIdleForReview() const
{
#ifdef Q_OS_WIN
    LASTINPUTINFO input{sizeof(LASTINPUTINFO), 0};
    return GetLastInputInfo(&input) && GetTickCount() - input.dwTime >= 5 * 60 * 1000;
#else
    return false;
#endif
}

bool StudyCompanion::desktopReducesMotion() const
{
#ifdef Q_OS_WIN
    BOOL enabled = TRUE;
    return SystemParametersInfoW(SPI_GETCLIENTAREAANIMATION, 0, &enabled, 0) && !enabled;
#else
    return false;
#endif
}

bool StudyCompanion::alphaHit(const QImage &image, const QPointF &point, const QSizeF &extent) const
{
    if (image.isNull() || !image.hasAlphaChannel() || extent.isEmpty())
        return true;
    if (point.x() < 0 || point.y() < 0 || point.x() >= extent.width() || point.y() >= extent.height())
        return false;

    const int x = int(point.x() * image.width() / extent.width());
    const int y = int(point.y() * image.height() / extent.height());
    // Include immediate neighboring pixels so that thin animated edges remain draggable.
    for (int row = qMax(0, y - 2); row <= qMin(image.height() - 1, y + 2); ++row) {
        for (int column = qMax(0, x - 2); column <= qMin(image.width() - 1, x + 2); ++column) {
            if (qAlpha(image.pixel(column, row)) >= 20)
                return true;
        }
    }
    return false;
}

bool StudyCompanion::desktopPassThrough(QWindow *window, bool enabled) const
{
#ifdef Q_OS_WIN
    if (window && window->isVisible()) {
        const auto handle = reinterpret_cast<HWND>(window->winId());
        const LONG_PTR style = GetWindowLongPtrW(handle, GWL_EXSTYLE);
        if (!(style & WS_EX_LAYERED))
            return false;
        const LONG_PTR desired = enabled ? style | WS_EX_TRANSPARENT : style & ~WS_EX_TRANSPARENT;
        if (style != desired)
            SetWindowLongPtrW(handle, GWL_EXSTYLE, desired);
        return (GetWindowLongPtrW(handle, GWL_EXSTYLE) & WS_EX_TRANSPARENT) == (enabled ? WS_EX_TRANSPARENT : 0);
    }
#endif
    return false;
}

void StudyCompanion::roundPopup(QWindow *window, int radius) const
{
    if (!window || window->size().isEmpty())
        return;
    QPainterPath path;
    path.addRoundedRect(QRectF(QPointF(), QSizeF(window->size())), radius, radius);
    window->setMask(QRegion(path.toFillPolygon().toPolygon()));
}

namespace
{
QList<QRect> availableScreenAreas()
{
    QList<QRect> areas;
    const auto screens = QGuiApplication::screens();
    areas.reserve(screens.size());
    for (const QScreen *screen : screens)
        areas.append(screen->availableGeometry());
    return areas;
}
}

QRect StudyCompanion::snapPosition(const QRect &rect) const
{
    const auto areas = availableScreenAreas();
    return areas.isEmpty() ? rect : WindowPlacement::snapToEdges(rect, areas);
}

QRect StudyCompanion::clampPosition(const QRect &rect) const
{
    const auto areas = availableScreenAreas();
    return areas.isEmpty() ? rect : WindowPlacement::fitPosition(rect, areas);
}

QRect StudyCompanion::movePosition(const QRect &rect, int dx, int dy) const
{
    const auto areas = availableScreenAreas();
    return areas.isEmpty() ? rect.translated(dx, dy) : WindowPlacement::nudge(rect, QPoint(dx, dy), areas);
}
