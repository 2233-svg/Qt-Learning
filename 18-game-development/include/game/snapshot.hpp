#pragma once
#include "math.hpp"
#include <algorithm>
#include <cmath>
#include <deque>
#include <optional>

namespace game {
struct Snapshot { int tick; Vec2 position; };
class SnapshotBuffer {
public:
    bool receive(Snapshot sample) {
        if (sample.tick < 0 || !std::isfinite(sample.position.x) || !std::isfinite(sample.position.y)) return false;
        // Drop duplicates and late packets. Tick wrap/reconnect require a separate epoch in production.
        if (!samples_.empty() && sample.tick <= samples_.back().tick) return false;
        samples_.push_back(sample);
        if (samples_.size() > capacity) samples_.pop_front();
        return true;
    }
    std::optional<Vec2> sample(double renderTick) const {
        if (samples_.empty() || !std::isfinite(renderTick)) return std::nullopt;
        if (renderTick <= samples_.front().tick) return samples_.front().position;
        for (std::size_t i = 1; i < samples_.size(); ++i) {
            const auto& a = samples_[i - 1]; const auto& b = samples_[i];
            if (renderTick <= b.tick)
                return lerp(a.position, b.position, (renderTick - a.tick) / (b.tick - a.tick));
        }
        return samples_.back().position; // Hold when starved, never extrapolate without a bound.
    }
    std::size_t size() const { return samples_.size(); }
    static constexpr std::size_t capacity = 32;
private:
    std::deque<Snapshot> samples_;
};
}
