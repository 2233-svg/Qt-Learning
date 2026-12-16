#include "game/arena.hpp"
#include "game/check.hpp"
#include "game/fixed_step.hpp"
int main() {
    return game::run("07 arena rules without Qt", [] {
        using namespace game;
        Arena moving;
        Input input; input.movement = {1, 1};
        const Vec2 start = moving.player;
        for (int i = 0; i < 30; ++i) moving.tick(input, FixedStep::dt);
        check(almostEqual(length(moving.player - start), 110), "normalized movement at fixed speed");
        Arena shot; shot.enemies.push_back({{535, 350}, 1});
        input = {}; input.aim = {700, 350}; input.firing = true;
        for (int i = 0; i < 12; ++i) shot.tick(input, FixedStep::dt);
        check(shot.kills == 1 && shot.enemies.empty(), "aim/fire/hit/despawn");
        Arena contact; contact.enemies.push_back({contact.player, 2});
        for (int i = 0; i < 12; ++i) contact.tick({}, FixedStep::dt);
        check(contact.fighter.hp == 80, "contact damage has invulnerability window");
        contact.fighter.hp = 0; contact.tick({}, FixedStep::dt);
        check(contact.state == RoundState::lost, "death ends round");
        const double ended = contact.elapsed; contact.tick({}, FixedStep::dt);
        check(almostEqual(contact.elapsed, ended), "ended simulation is frozen");
        Arena win; win.elapsed = 60 - FixedStep::dt / 2;
        win.tick({}, FixedStep::dt);
        check(win.state == RoundState::won, "survive 60 seconds wins");
        Arena bounds; input = {}; input.movement = {-1, -1};
        for (int i = 0; i < 180; ++i) bounds.tick(input, FixedStep::dt);
        check(bounds.player.x >= 32 && bounds.player.y >= 112, "arena boundaries");
    });
}
