#include "windowplacement.h"

#include <limits>

namespace
{
qint64 overlapArea(const QRect &first, const QRect &second)
{
    const QRect overlap = first.intersected(second);
    return overlap.isEmpty() ? 0 : qint64(overlap.width()) * overlap.height();
}

qint64 gapDistance(const QRect &rect, const QRect &area)
{
    int dx = 0;
    int dy = 0;
    if (rect.x() + rect.width() <= area.x())
        dx = area.x() - (rect.x() + rect.width());
    else if (rect.x() >= area.x() + area.width())
        dx = rect.x() - (area.x() + area.width());
    if (rect.y() + rect.height() <= area.y())
        dy = area.y() - (rect.y() + rect.height());
    else if (rect.y() >= area.y() + area.height())
        dy = rect.y() - (area.y() + area.height());
    return qint64(dx) * dx + qint64(dy) * dy;
}

QRect boundingArea(const QList<QRect> &areas)
{
    QRect bounds = areas.first();
    for (int index = 1; index < areas.size(); ++index)
        bounds = bounds.united(areas.at(index));
    return bounds;
}

int maximumLeft(const QRect &area, const QRect &rect)
{
    return area.x() + qMax(0, area.width() - rect.width());
}

int maximumTop(const QRect &area, const QRect &rect)
{
    return area.y() + qMax(0, area.height() - rect.height());
}
}

int WindowPlacement::bestAreaIndex(const QRect &rect, const QList<QRect> &areas)
{
    if (areas.isEmpty())
        return -1;
    int best = 0;
    qint64 bestOverlap = 0;
    qint64 bestDistance = std::numeric_limits<qint64>::max();
    for (int index = 0; index < areas.size(); ++index) {
        const auto overlap = overlapArea(rect, areas.at(index));
        if (overlap > 0) {
            if (overlap > bestOverlap) {
                bestOverlap = overlap;
                best = index;
            }
            continue;
        }
        if (bestOverlap > 0)
            continue;
        const auto distance = gapDistance(rect, areas.at(index));
        if (distance < bestDistance) {
            bestDistance = distance;
            best = index;
        }
    }
    return best;
}

QRect WindowPlacement::fitPosition(const QRect &rect, const QList<QRect> &areas)
{
    const int index = bestAreaIndex(rect, areas);
    if (index < 0)
        return rect;
    const QRect area = areas.at(index);
    const int x = qBound(area.x(), rect.x(), maximumLeft(area, rect));
    const int y = qBound(area.y(), rect.y(), maximumTop(area, rect));
    return QRect(QPoint(x, y), rect.size());
}

QRect WindowPlacement::snapToEdges(const QRect &rect, const QList<QRect> &areas, int threshold)
{
    const int index = bestAreaIndex(rect, areas);
    if (index < 0)
        return rect;
    const QRect area = areas.at(index);
    const int maxLeft = maximumLeft(area, rect);
    const int maxTop = maximumTop(area, rect);
    int x = qBound(area.x(), rect.x(), maxLeft);
    int y = qBound(area.y(), rect.y(), maxTop);
    if (x - area.x() <= threshold)
        x = area.x();
    else if (maxLeft - x <= threshold)
        x = maxLeft;
    if (y - area.y() <= threshold)
        y = area.y();
    else if (maxTop - y <= threshold)
        y = maxTop;
    return QRect(QPoint(x, y), rect.size());
}

QRect WindowPlacement::nudge(const QRect &rect, const QPoint &delta, const QList<QRect> &areas)
{
    if (areas.isEmpty())
        return rect.translated(delta);
    // Keyboard moves may cross the border between two adjacent monitors, so the
    // limit is the bounding rectangle of all screens rather than a single one.
    const QRect bounds = boundingArea(areas);
    const QRect moved = rect.translated(delta);
    const int x = qBound(bounds.x(), moved.x(), maximumLeft(bounds, moved));
    const int y = qBound(bounds.y(), moved.y(), maximumTop(bounds, moved));
    return QRect(QPoint(x, y), moved.size());
}
