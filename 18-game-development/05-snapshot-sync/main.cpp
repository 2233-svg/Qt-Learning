#include "game/check.hpp"
#include "game/snapshot.hpp"
#include <limits>
int main() {
    return game::run("05 offline packet simulation", [] {
        using namespace game;
        SnapshotBuffer buffer;
        check(!buffer.sample(0).has_value(), "empty history");
        check(buffer.receive({0, {0, 0}}), "first packet");
        check(buffer.receive({6, {60, 0}}), "next packet");
        check(!buffer.receive({6, {999, 0}}), "duplicate packet");
        check(!buffer.receive({3, {30, 0}}), "reordered old packet");
        check(almostEqual(buffer.sample(3)->x, 30), "interpolate midpoint");
        buffer.receive({18, {180, 0}}); // tick 12 lost
        check(almostEqual(buffer.sample(12)->x, 120), "interpolate across lost packet");
        check(almostEqual(buffer.sample(100)->x, 180), "hold on starvation");
        check(almostEqual(buffer.sample(-10)->x, 0), "hold before oldest packet");
        check(!buffer.receive({19, {std::numeric_limits<double>::quiet_NaN(), 0}}), "invalid position");
        for (int i = 19; i < 100; ++i) buffer.receive({i, {i * 10.0, 0}});
        check(buffer.size() == SnapshotBuffer::capacity, "bounded packet history");
        std::cout << "Server 10 Hz, simulation 60 Hz. Render at serverTick - 6.\n"
                     "Duplicate/late/lost packets tested; this demo opens no socket.\n";
    });
}
