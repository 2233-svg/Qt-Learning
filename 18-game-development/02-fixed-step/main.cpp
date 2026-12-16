#include "game/check.hpp"
#include "game/fixed_step.hpp"
int main() {
    return game::run("02 fixed simulation tick", [] {
        using namespace game;
        for (const int fps : {30, 60, 144}) {
            FixedStep loop;
            int ticks = 0;
            double position = 0;
            for (int frame = 0; frame < fps * 2; ++frame)
                loop.advance(1.0 / fps, [&](double dt) { ++ticks; position += 180 * dt; });
            check(ticks == 120 && almostEqual(position, 360), "render rate changed gameplay");
            std::cout << fps << " FPS -> " << ticks << " ticks, distance=" << position << '\n';
        }
        FixedStep stalled;
        check(stalled.advance(2, [](double) {}) == FixedStep::maxSteps, "catch-up budget");
        check(stalled.droppedSeconds() > 1.8, "overload must be visible");
        check(stalled.alpha() >= 0 && stalled.alpha() < 1, "interpolation factor");
        bool rejected = false;
        try { stalled.advance(-1, [](double) {}); } catch (const std::invalid_argument&) { rejected = true; }
        check(rejected, "negative elapsed time");
    });
}
