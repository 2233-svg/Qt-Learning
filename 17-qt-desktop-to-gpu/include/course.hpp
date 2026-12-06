#pragma once
#include "../../common/console_utf8.hpp"
#include <iostream>
#include <stdexcept>

namespace course {
inline void require(bool condition, const char* text) { if (!condition) throw std::runtime_error(text); }
template<class T, class U>
void expect(const T& actual, const U& expected, const char* text)
{
    std::cout << text << "：actual=" << actual << " expected=" << expected << '\n';
    require(actual == expected, text);
}
template<class F> int run(const char* title, F body)
{
    console_utf8::configure();
    try { std::cout << title << '\n'; body(); std::cout << "PASS\n"; return 0; }
    catch (const std::exception& error) { std::cerr << "FAIL: " << error.what() << '\n'; return 1; }
}
}
