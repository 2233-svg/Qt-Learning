#pragma once
#include <algorithm>
#include <cmath>
#include <stdexcept>

namespace game {
enum class LifeState { alive, dead };
struct Fighter {
    int hp = 100;
    double cooldown = 0;
    LifeState state() const { return hp > 0 ? LifeState::alive : LifeState::dead; }
    bool fire() {
        if (state() == LifeState::dead || cooldown > 1e-9) return false;
        cooldown = 0.2;
        return true;
    }
    void tick(double dt) {
        if (!std::isfinite(dt) || dt < 0) throw std::invalid_argument("invalid dt");
        cooldown = std::max(0.0, cooldown - dt);
    }
    void damage(int amount) {
        if (amount < 0) throw std::invalid_argument("negative damage");
        hp -= std::min(hp, amount);
    }
};
struct Inventory {
    int coins = 20, potions = 0;
    static constexpr int capacity = 3;
    bool buyPotion(int price) {
        if (price <= 0 || price > coins || potions >= capacity) return false;
        // Commit only after every precondition succeeds.
        coins -= price;
        ++potions;
        return true;
    }
    bool heal(Fighter& fighter) {
        if (potions == 0 || fighter.state() == LifeState::dead || fighter.hp >= 100) return false;
        --potions;
        fighter.hp = std::min(100, fighter.hp + 25);
        return true;
    }
};
}
