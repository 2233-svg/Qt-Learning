#pragma once
#include <algorithm>
#include <cmath>
#include <stdexcept>

namespace game {
// Seconds everywhere. Render frames supply elapsed time; simulation always uses dt.
class FixedStep {
public:
    static constexpr double dt = 1.0 / 60.0;
    static constexpr int maxSteps = 8;
    template<class F> int advance(double seconds, F update) {
        if (!std::isfinite(seconds) || seconds < 0) throw std::invalid_argument("invalid frame time");
        const double accepted = std::min(seconds, 0.25);
        dropped_ += seconds - accepted;
        accumulator_ += accepted;
        int steps = 0;
        while (accumulator_ + 1e-12 >= dt && steps < maxSteps) {
            update(dt);
            accumulator_ = std::max(0.0, accumulator_ - dt);
            ++steps;
        }
        // Overload policy: sacrifice simulated wall time rather than freeze rendering.
        if (accumulator_ + 1e-12 >= dt) {
            const double retained = std::fmod(accumulator_, dt);
            dropped_ += accumulator_ - retained;
            accumulator_ = retained;
        }
        return steps;
    }
    double alpha() const { return accumulator_ / dt; }
    double droppedSeconds() const { return dropped_; }
    void reset() { accumulator_ = dropped_ = 0; }
private:
    double accumulator_ = 0, dropped_ = 0;
};
}
