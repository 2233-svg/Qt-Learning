// 11.08 enum class
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <type_traits>

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference11 {
// enum class 的枚举项在自己的作用域里。要写 Status::running，默认编号从 0 开始递增。
enum class Status { idle, running };
int enum_value() {
    // is_convertible 查询能否隐式转换。这里必须写 static_cast<int> 才能取出枚举项的整数值。
    static_assert(!std::is_convertible<Status, int>::value, "不允许隐式转整数");
    return static_cast<int>(Status::running);
}
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "11.08", "enum class", "显式转换 running 得到 1",
        [] { lesson_check::run(reference11::enum_value); },
        [] { lesson_check::run(practice11::enum_value); });
}
