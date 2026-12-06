#pragma once
#include "../../common/console_utf8.hpp"
#include <iostream>
#include <stdexcept>
#include <string>

namespace lesson {
struct Unsupported : std::runtime_error {
    using std::runtime_error::runtime_error;
};
inline void require(bool condition, const char* description)
{
    if (!condition) throw std::runtime_error(description);
}
template<class Actual, class Expected>
void expect(const Actual& actual, const Expected& expected, const char* description)
{
    std::cout << description << "：实际=" << actual << "，期望=" << expected << '\n';
    require(actual == expected, description);
}
template<class Function>
int run(const char* number, const char* title, const char* goal, Function body)
{
    console_utf8::configure();
    std::cout << '[' << number << "] " << title << "\n观察目标：" << goal << '\n';
    try {
        body();
        std::cout << "PASS：结果检查通过\n";
        return 0;
    } catch (const Unsupported& error) {
        std::cout << "SKIP：" << error.what() << '\n';
        return 77;
    } catch (const std::exception& error) {
        std::cerr << "FAIL：" << error.what() << '\n';
        return 1;
    }
}
} // namespace lesson
