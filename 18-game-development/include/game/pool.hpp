#pragma once
#include <cstddef>
#include <cstdint>
#include <optional>
#include <vector>

namespace game {
struct Handle { std::size_t index; std::uint64_t generation; };
template<class T> class Pool {
    struct Slot { T value{}; std::uint64_t generation = 0; bool active = false; };
public:
    explicit Pool(std::size_t capacity) : slots_(capacity) {
        free_.reserve(capacity);
        for (std::size_t i = capacity; i > 0; --i) free_.push_back(i - 1);
    }
    std::optional<Handle> spawn(T value) {
        if (free_.empty()) return std::nullopt;
        const auto index = free_.back(); free_.pop_back();
        auto& slot = slots_[index]; slot.value = value; slot.active = true;
        return Handle{index, slot.generation};
    }
    T* get(Handle handle) {
        if (handle.index >= slots_.size()) return nullptr;
        auto& slot = slots_[handle.index];
        return slot.active && slot.generation == handle.generation ? &slot.value : nullptr;
    }
    bool release(Handle handle) {
        if (!get(handle)) return false;
        auto& slot = slots_[handle.index]; slot.active = false; ++slot.generation;
        free_.push_back(handle.index); return true;
    }
private:
    std::vector<Slot> slots_;
    std::vector<std::size_t> free_;
};
}
