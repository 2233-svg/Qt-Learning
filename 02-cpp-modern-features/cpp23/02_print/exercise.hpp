#pragma once
#include "../../common/lab.hpp"
#include <version>
#include <cstdio>
#include <memory>
#if defined(__cpp_lib_print) && __cpp_lib_print >= 202207L
#include <print>
#endif

namespace practice23 {
// 23.02：用 std::print(FILE*,...) 向指定流输出 "Hello, C++23! 0042\n"。
inline void print_message(std::FILE*) { throw lab::Pending(); }
}
