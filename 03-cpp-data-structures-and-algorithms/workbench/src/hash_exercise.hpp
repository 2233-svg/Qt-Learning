#pragma once

#include "trace_api.hpp"

#include <optional>
#include <stdexcept>

namespace hash_exercise {

using Slots = std::vector<std::optional<int>>;

inline std::vector<std::string> labels(const Slots& slots)
{
    std::vector<std::string> values;
    for (const auto& slot : slots)
        values.push_back(slot ? std::to_string(*slot) : "空");
    return values;
}

inline std::size_t probe(const Slots& slots, int key,
                         std::source_location source = std::source_location::current())
{
    const auto capacity = static_cast<int>(slots.size());
    if (capacity == 0)
        throw std::invalid_argument("capacity must be positive");
    const int remainder = key % capacity;
    auto slot = static_cast<std::size_t>(remainder < 0 ? remainder + capacity : remainder);
    for (int scanned = 0; scanned < capacity; ++scanned) {
        if (!slots[slot] || slots[slot] == key)
            return slot;
        trace::hashTable(labels(slots), static_cast<int>(slot), "发生冲突，检查下一个槽位", source);
        slot = (slot + 1) % slots.size();
    }
    throw std::overflow_error("table is full");
}

} // namespace hash_exercise
