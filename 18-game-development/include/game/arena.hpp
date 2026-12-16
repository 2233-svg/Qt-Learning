#pragma once
#include "combat.hpp"
#include "math.hpp"
#include <algorithm>
#include <random>
#include <vector>

namespace game {
struct Input { Vec2 movement{}, aim{480, 160}; bool firing = false; };
struct Enemy { Vec2 position; int hp = 2; };
struct Bullet { Vec2 position, velocity; double life = 1.5; };
enum class RoundState { playing, lost, won };
class Arena {
public:
    Vec2 player{480, 350};
    Fighter fighter;
    std::vector<Enemy> enemies;
    std::vector<Bullet> bullets;
    int kills = 0;
    double elapsed = 0, invulnerability = 0;
    RoundState state = RoundState::playing;
    static constexpr double width = 960, height = 640;
    void tick(const Input& input, double dt) {
        if (!std::isfinite(dt) || dt <= 0 || dt > 0.1) throw std::invalid_argument("arena tick must be in (0, 0.1]");
        if (state != RoundState::playing) return;
        elapsed += dt;
        fighter.tick(dt);
        invulnerability = std::max(0.0, invulnerability - dt);
        player = player + normalized(input.movement) * (220 * dt);
        player.x = std::clamp(player.x, 32.0, width - 32);
        player.y = std::clamp(player.y, 112.0, height - 32);
        if (input.firing && length(input.aim - player) > 1 && bullets.size() < 128 && fighter.fire())
            bullets.push_back({player, normalized(input.aim - player) * 640, 1.5});
        spawnClock_ -= dt;
        if (spawnClock_ <= 0 && enemies.size() < 80) {
            std::uniform_real_distribution<double> x(40, width - 40), y(120, height - 40);
            const int edge = spawned_++ % 4;
            Vec2 position = edge < 2 ? Vec2{x(random_), edge == 0 ? 105.0 : height - 20}
                                    : Vec2{edge == 2 ? 20.0 : width - 20, y(random_)};
            enemies.push_back({position, 2});
            spawnClock_ = std::max(0.22, 0.9 - elapsed * 0.01);
        }
        for (auto& enemy : enemies) {
            enemy.position = enemy.position + normalized(player - enemy.position) * ((65 + elapsed * 0.8) * dt);
            if (length(enemy.position - player) < 27 && invulnerability <= 0) {
                fighter.damage(20); invulnerability = 0.8;
            }
        }
        for (auto& bullet : bullets) {
            const Vec2 next = bullet.position + bullet.velocity * dt;
            for (auto& enemy : enemies) {
                if (enemy.hp > 0 && segmentHitsCircle(bullet.position, next, enemy.position, 18)) {
                    --enemy.hp; bullet.life = 0;
                    if (enemy.hp == 0) ++kills;
                    break; // One projectile hits one enemy; vector order is the tie-breaker.
                }
            }
            bullet.position = next; bullet.life -= dt;
        }
        enemies.erase(std::remove_if(enemies.begin(), enemies.end(), [](const auto& e) { return e.hp <= 0; }), enemies.end());
        bullets.erase(std::remove_if(bullets.begin(), bullets.end(), [](const auto& b) {
            return b.life <= 0 || b.position.x < 0 || b.position.x > width || b.position.y < 80 || b.position.y > height;
        }), bullets.end());
        if (fighter.state() == LifeState::dead) state = RoundState::lost;
        else if (elapsed >= 60) state = RoundState::won;
    }
private:
    std::mt19937 random_{2026}; // Repeatable starting seed; not cross-platform bitwise determinism.
    double spawnClock_ = 0.8;
    int spawned_ = 0;
};
}
