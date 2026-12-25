#include "hash_exercise.hpp"

int main()
{
    hash_exercise::Slots oldSlots(5);
    for (int key : {2, 7, 12})
        oldSlots[hash_exercise::probe(oldSlots, key)] = key;
    trace::hashTable(hash_exercise::labels(oldSlots), -1, "扩容前的 5 个槽位");

    hash_exercise::Slots newSlots(10);
    for (const auto& key : oldSlots) {
        if (!key)
            continue;

        const auto slot = hash_exercise::probe(newSlots, *key);
        newSlots[slot] = key;
        trace::hashTable(hash_exercise::labels(newSlots), static_cast<int>(slot),
                         "按新容量重新定位键 " + std::to_string(*key));
    }
}
