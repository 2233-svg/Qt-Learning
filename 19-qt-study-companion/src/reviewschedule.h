#pragma once

#include <algorithm>
#include <array>
#include <cmath>

namespace ReviewSchedule
{
// FSRS-6 default weights and memory equations, adapted from py-fsrs 6.3.5.
// See tools/fsrs-LICENSE.txt. The desktop quiz schedules in whole days.
struct Card { double stability = 0; double difficulty = 0; };

inline Card review(Card card, int elapsedDays, bool recalled)
{
    constexpr std::array<double, 21> w{0.212, 1.2931, 2.3065, 8.2956, 6.4133,
        0.8334, 3.0194, 0.001, 1.8722, 0.1666, 0.796, 1.4835, 0.0614,
        0.2629, 1.6483, 0.6014, 1.8729, 0.5425, 0.0912, 0.0658, 0.1542};
    const int rating = recalled ? 3 : 1; // Good or Again
    const auto initialDifficulty = [&](int grade) { return w[4] - std::expm1(w[5] * (grade - 1)); };
    if (card.stability <= 0)
        return {w[rating - 1], std::clamp(initialDifficulty(rating), 1.0, 10.0)};

    const double stability = card.stability;
    const double difficulty = card.difficulty;
    if (elapsedDays <= 0) {
        const double factor = std::exp(w[17] * (rating - 3 + w[18])) * std::pow(stability, -w[19]);
        card.stability *= recalled ? std::max(1.0, factor) : factor;
    } else {
        const double factor = std::expm1(std::log(0.9) / -w[20]);
        const double retrievability = std::pow(1 + factor * elapsedDays / stability, -w[20]);
        if (recalled) {
            card.stability *= 1 + std::exp(w[8]) * (11 - difficulty) * std::pow(stability, -w[9])
                * std::expm1((1 - retrievability) * w[10]);
        } else {
            const double forgotten = w[11] * std::pow(difficulty, -w[12])
                * std::expm1(w[13] * std::log1p(stability)) * std::exp((1 - retrievability) * w[14]);
            card.stability = std::min(forgotten, stability / std::exp(w[17] * w[18]));
        }
    }
    const double damped = difficulty - (10 - difficulty) * w[6] * (rating - 3) / 9;
    card.difficulty = std::clamp(w[7] * initialDifficulty(4) + (1 - w[7]) * damped, 1.0, 10.0);
    card.stability = std::max(0.001, card.stability);
    return card;
}

inline int interval(Card card)
{
    // At the default target retention of 90%, interval equals stability.
    return static_cast<int>(std::round(std::clamp(card.stability, 1.0, 36500.0)));
}
}
