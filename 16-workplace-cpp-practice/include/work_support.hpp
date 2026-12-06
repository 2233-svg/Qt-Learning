#pragma once
#include "../../common/console_utf8.hpp"
#include <iostream>
#include <stdexcept>

namespace work {
inline void require(bool condition, const char* message)
{
    if (!condition) throw std::runtime_error(message);
}
template<class Actual, class Expected>
void expect(const Actual& actual, const Expected& expected, const char* message)
{
    std::cout << message << "：实际=" << actual << "，期望=" << expected << '\n';
    require(actual == expected, message);
}
template<class Function>
int run(const char* title, Function body)
{
    console_utf8::configure();
    std::cout << title << '\n';
    try { body(); std::cout << "PASS\n"; return 0; }
    catch (const std::exception& error) { std::cerr << "FAIL: " << error.what() << '\n'; return 1; }
}
}
