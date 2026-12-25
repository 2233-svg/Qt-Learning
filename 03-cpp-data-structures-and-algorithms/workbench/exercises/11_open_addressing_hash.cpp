#include "hash_exercise.hpp"

int main()
{
    hash_exercise::Slots slots(5);
    for (int key : {2, 7, 12}) {
        const auto slot = hash_exercise::probe(slots, key);
        slots[slot] = key;
        trace::hashTable(hash_exercise::labels(slots), static_cast<int>(slot),
                         "写入键 " + std::to_string(key));
    }

    const int query = @NODE_VALUE@;
    const auto slot = hash_exercise::probe(slots, query);
    trace::hashTable(hash_exercise::labels(slots), static_cast<int>(slot),
                     slots[slot] ? "找到键 " + std::to_string(query)
                                 : "遇到空槽，键不存在");
}
