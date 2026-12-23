// 17.05 any
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <any>
#include <string>

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference17 {
// std::any 可以保存一个可拷贝类型的值，例如 int 或 std::string，也可以为空。
// const std::any& 让函数通过引用读取这个 any，避免复制，且不能修改它。
int safe_any(const std::any& value) {
    // &value 取 any 的地址，选中 any_cast 的指针版本。内部恰好存了 int 才返回指向它的指针。
    // 内部是其他类型或为空时返回 nullptr。例如存的是 double 也不会自动转成 int。
    const int* result = std::any_cast<int>(&value);
    // 指针非空时用 *result 读出整数，否则按本题约定返回 -1。
    return result ? *result : -1;
}
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "17.05", "any", "安全读取整数，错误类型和空值返回 -1",
        [] { lesson_check::run(reference17::safe_any); },
        [] { lesson_check::run(practice17::safe_any); });
}
