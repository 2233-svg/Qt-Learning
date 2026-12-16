#pragma once
#include <algorithm>
#include <cmath>

namespace game {
struct Vec2 {
    double x = 0, y = 0;
    Vec2 operator+(Vec2 b) const { return {x + b.x, y + b.y}; }
    Vec2 operator-(Vec2 b) const { return {x - b.x, y - b.y}; }
    Vec2 operator*(double s) const { return {x * s, y * s}; }
};
inline double dot(Vec2 a, Vec2 b) { return a.x * b.x + a.y * b.y; }
inline double length(Vec2 v) { return std::hypot(v.x, v.y); }
inline Vec2 normalized(Vec2 v) {
    const double n = length(v);
    return n > 1e-12 ? v * (1.0 / n) : Vec2{};
}
inline Vec2 lerp(Vec2 a, Vec2 b, double t) { return a + (b - a) * t; }
inline bool segmentHitsCircle(Vec2 start, Vec2 end, Vec2 center, double radius) {
    const Vec2 segment = end - start;
    const double squaredLength = dot(segment, segment);
    const double t = squaredLength > 1e-12
        ? std::clamp(dot(center - start, segment) / squaredLength, 0.0, 1.0) : 0;
    return length(start + segment * t - center) <= radius;
}
}
