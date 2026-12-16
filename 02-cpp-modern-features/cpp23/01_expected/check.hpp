#pragma once
#include "../../common/lab.hpp"
#include <version>
#include <string>
#if defined(__cpp_lib_expected) && __cpp_lib_expected >= 202202L
#include <expected>
#endif

namespace lesson_check {
template<class Function>
void run(Function f) {
#if defined(__cpp_lib_expected) && __cpp_lib_expected >= 202202L
            
            // 分别构造成功与失败案例。has_value() 为真时读 *good，为假时可读 bad.error()。
            auto good = f(10,2), bad = f(10,0);
            lab::require(good.has_value(), "正常除法应成功"); lab::equal(*good, 5, "除法结果");
            lab::require(!bad.has_value(), "除零应失败"); lab::equal(bad.error(), "division by zero", "错误消息");
            lab::equal(f(-9,2).value_or(0), -4, "向零截断");
#else
            (void)f; throw lab::Unsupported("标准库未实现 std::expected。");
#endif
}
}
