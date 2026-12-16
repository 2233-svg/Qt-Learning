#include "game/check.hpp"
#include "game/combat.hpp"
int main() {
    return game::run("03 combat and inventory transactions", [] {
        using namespace game;
        Fighter player;
        check(player.fire() && !player.fire(), "cooldown blocks repeated firing");
        player.tick(0.2);
        check(player.fire(), "cooldown expires");
        bool rejected = false;
        try { player.damage(-1); } catch (const std::invalid_argument&) { rejected = true; }
        check(rejected && player.hp == 100, "negative damage cannot heal");
        player.damage(0);
        check(player.hp == 100, "zero damage");
        Inventory bag;
        check(!bag.buyPotion(-5) && bag.coins == 20, "invalid price cannot mint currency");
        check(bag.buyPotion(5), "purchase");
        check(!bag.heal(player) && bag.potions == 1, "full health keeps potion");
        player.damage(40);
        check(bag.heal(player) && player.hp == 85, "potion restores health");
        for (int i = 0; i < 3; ++i) check(bag.buyPotion(5), "fill bag");
        bag.coins = 10;
        check(!bag.buyPotion(5) && bag.coins == 10, "full bag cannot charge money");
        player.damage(1000);
        check(player.hp == 0 && !player.fire() && !bag.heal(player), "dead state blocks actions");
        std::cout << "hp=" << player.hp << ", coins=" << bag.coins << ", potions=" << bag.potions << '\n';
    });
}
