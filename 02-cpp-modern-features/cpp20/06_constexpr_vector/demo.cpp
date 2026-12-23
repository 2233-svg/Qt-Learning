// 20.06 constexpr 动态分配
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <vector>
#include <numeric>

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference20 {
constexpr int vector_sum() {
    // C++20 允许在常量求值中使用 vector。这里在函数内申请存储，也在求值结束前自动释放。
    std::vector<int> values{1,2,3};
    values.push_back(4);
    // accumulate 从 0 开始依次累加，返回整数。下面的 static_assert 强制在编译时运行 vector_sum。
    return std::accumulate(values.begin(),values.end(),0);
} // 编译期分配的内存在常量求值结束前释放。
int constexpr_vector() { static_assert(vector_sum() == 10); return vector_sum(); }
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "20.06", "constexpr 动态分配", "在常量求值内创建并销毁 vector，返回 sum=10",
        [] { lesson_check::run(reference20::constexpr_vector); },
        [] { lesson_check::run(practice20::constexpr_vector); });
}
