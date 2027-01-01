#pragma once

#include <QList>
#include <QRect>

// Placement helpers for the desktop pet across monitors. All rectangles are in
// Qt's logical (device independent) screen coordinates, so a 150% display and a
// 100% display can be compared in the same space.
namespace WindowPlacement
{
constexpr int EdgeSnapDistance = 24;

// Returns the index of the available area that overlaps `rect` the most. When
// there is no overlap at all, the area nearest to the rectangle centre wins.
// Returns -1 for an empty list.
int bestAreaIndex(const QRect &rect, const QList<QRect> &areas);

// Moves `rect` so that it stays inside the chosen available area without
// changing its size. A rectangle larger than the area is aligned to its origin.
QRect fitPosition(const QRect &rect, const QList<QRect> &areas);

// Like fitPosition, but also snaps to an edge when the rectangle is already
// within `threshold` logical pixels of it.
QRect snapToEdges(const QRect &rect, const QList<QRect> &areas, int threshold = EdgeSnapDistance);

// Translates the rectangle by `delta` and keeps it inside the same available area.
QRect nudge(const QRect &rect, const QPoint &delta, const QList<QRect> &areas);
}
