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
// FILE* 是调用者给的输出流，写入时沿用这个流，由调用者负责关闭。
inline void print_message(std::FILE*) { throw lab::Pending(); }
}
