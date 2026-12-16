#include "game/check.hpp"
#include "game/math.hpp"
int main() {
    return game::run("01 vector / aim / swept hit", [] {
        using namespace game;
        const Vec2 direction = normalized({1, 1});
        check(almostEqual(length(direction * 180), 180), "diagonal movement must not be faster");
        check(almostEqual(length(normalized({0, 0})), 0), "zero input must be safe");
        check(almostEqual(dot({1, 0}, {0, 1}), 0), "perpendicular directions");
        check(segmentHitsCircle({0, 0}, {100, 0}, {50, 0}, 2), "fast projectile must hit between frames");
        check(!segmentHitsCircle({0, 0}, {100, 0}, {50, 4}, 2), "near miss");
        check(segmentHitsCircle({0, 0}, {0, 0}, {0, 0}, 2), "stationary overlap");
        std::cout << "180 units/s diagonal velocity: " << direction.x * 180 << ", " << direction.y * 180 << '\n';
    });
}
