#pragma once
#include "console_utf8.hpp"
#include <cmath>
#include <exception>
#include <iostream>
#include <stdexcept>
#include <string>

namespace game {
inline void check(bool condition, const char* message) {
    if (!condition) throw std::runtime_error(message);
}
inline bool almostEqual(double a, double b, double tolerance = 1e-8) {
    return std::abs(a - b) <= tolerance;
}
template<class F> int run(const char* name, F body) {
    console_utf8::configure();
    try { body(); std::cout << "PASS " << name << '\n'; return 0; }
    catch (const std::exception& e) { std::cerr << "FAIL " << name << ": " << e.what() << '\n'; return 1; }
}
}
