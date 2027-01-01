#include "windowplacement.h"

#include <QTest>

class WindowPlacementTest : public QObject
{
    Q_OBJECT

private slots:
    void picksAreaWithLargestOverlap();
    void picksNearestAreaWhenOffScreen();
    void clampsRectanglesInsideAvailableArea();
    void snapsToEdgesWithinThreshold();
    void movesAcrossScreensWithBounds();
    void handlesOversizedRectangles();
};

namespace
{
// Primary 1920x1080, a 2560x1440 monitor to the right and a 1280x720 logical
// monitor (150% scaling) to the left. Available areas exclude a task bar.
const QList<QRect> &areas()
{
    static const QList<QRect> list{QRect(0, 0, 1920, 1040), QRect(1920, 0, 2560, 1400),
                                   QRect(-1280, 0, 1280, 680)};
    return list;
}
}

void WindowPlacementTest::picksAreaWithLargestOverlap()
{
    QCOMPARE(WindowPlacement::bestAreaIndex(QRect(100, 100, 200, 300), areas()), 0);
    QCOMPARE(WindowPlacement::bestAreaIndex(QRect(2000, 100, 200, 300), areas()), 1);
    QCOMPARE(WindowPlacement::bestAreaIndex(QRect(-1000, 100, 200, 300), areas()), 2);
    // Straddles the border: the larger part wins.
    QCOMPARE(WindowPlacement::bestAreaIndex(QRect(1800, 100, 200, 300), areas()), 0);
    QCOMPARE(WindowPlacement::bestAreaIndex(QRect(1850, 100, 200, 300), areas()), 1);
    QCOMPARE(WindowPlacement::bestAreaIndex(QRect(0, 0, 10, 10), {}), -1);
}

void WindowPlacementTest::picksNearestAreaWhenOffScreen()
{
    QCOMPARE(WindowPlacement::bestAreaIndex(QRect(-3000, -3000, 50, 50), areas()), 2);
    QCOMPARE(WindowPlacement::bestAreaIndex(QRect(9000, 3000, 50, 50), areas()), 1);
}

void WindowPlacementTest::clampsRectanglesInsideAvailableArea()
{
    const QRect below(5000, 2000, 200, 300);
    QCOMPARE(WindowPlacement::fitPosition(below, areas()), QRect(4280, 1100, 200, 300));
    const QRect abovePrimary(100, -400, 200, 300);
    QCOMPARE(WindowPlacement::fitPosition(abovePrimary, areas()), QRect(100, 0, 200, 300));
    const QRect alreadyInside(500, 400, 200, 300);
    QCOMPARE(WindowPlacement::fitPosition(alreadyInside, areas()), alreadyInside);
}

void WindowPlacementTest::snapsToEdgesWithinThreshold()
{
    QCOMPARE(WindowPlacement::snapToEdges(QRect(10, 500, 200, 300), areas()), QRect(0, 500, 200, 300));
    QCOMPARE(WindowPlacement::snapToEdges(QRect(1705, 500, 200, 300), areas()), QRect(1720, 500, 200, 300));
    QCOMPARE(WindowPlacement::snapToEdges(QRect(500, 5, 200, 300), areas()), QRect(500, 0, 200, 300));
    QCOMPARE(WindowPlacement::snapToEdges(QRect(500, 730, 200, 300), areas()), QRect(500, 740, 200, 300));
    // Beyond the threshold the position is kept, only out-of-bounds positions move.
    QCOMPARE(WindowPlacement::snapToEdges(QRect(40, 500, 200, 300), areas()), QRect(40, 500, 200, 300));
    QCOMPARE(WindowPlacement::snapToEdges(QRect(500, 30, 200, 300), areas()), QRect(500, 30, 200, 300));
    QCOMPARE(WindowPlacement::snapToEdges(QRect(-50, 500, 200, 300), areas()), QRect(0, 500, 200, 300));
}

void WindowPlacementTest::movesAcrossScreensWithBounds()
{
    const QRect onPrimary(1800, 300, 200, 300);
    QCOMPARE(WindowPlacement::nudge(onPrimary, QPoint(200, 0), areas()), QRect(2000, 300, 200, 300));
    QCOMPARE(WindowPlacement::nudge(onPrimary, QPoint(99999, 0), areas()), QRect(4280, 300, 200, 300));
    const QRect onRight(4280, 300, 200, 300);
    QCOMPARE(WindowPlacement::nudge(onRight, QPoint(40, 0), areas()), onRight);
    // A step left from the right monitor lands on the primary monitor.
    QCOMPARE(WindowPlacement::nudge(QRect(1930, 300, 200, 300), QPoint(-300, 0), areas()), QRect(1630, 300, 200, 300));
    // Keyboard steps may walk across the seam to the left monitor.
    QCOMPARE(WindowPlacement::nudge(QRect(100, 100, 200, 300), QPoint(-500, 0), areas()), QRect(-400, 100, 200, 300));
    QCOMPARE(WindowPlacement::nudge(QRect(-1270, 100, 200, 300), QPoint(-100, 0), areas()), QRect(-1280, 100, 200, 300));
}

void WindowPlacementTest::handlesOversizedRectangles()
{
    const QRect wide(500, 200, 3000, 300);
    // Larger than any single screen: aligned to the area with the most overlap.
    QCOMPARE(WindowPlacement::fitPosition(wide, areas()), QRect(1920, 200, 3000, 300));
    QCOMPARE(WindowPlacement::snapToEdges(wide, areas()), QRect(1920, 200, 3000, 300));
    QCOMPARE(WindowPlacement::nudge(wide, QPoint(-100, -100), areas()), QRect(400, 100, 3000, 300));
    QCOMPARE(WindowPlacement::nudge(wide, QPoint(-9999, -9999), areas()), QRect(-1280, 0, 3000, 300));
}

QTEST_MAIN(WindowPlacementTest)
#include "windowplacement_test.moc"
