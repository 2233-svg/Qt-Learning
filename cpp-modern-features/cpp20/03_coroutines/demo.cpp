// 20.03 Coroutines
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <vector>
#include "generator.hpp"

#include "exercise.hpp"
#include "check.hpp"

namespace reference20 {
Generator sequence(int count) {
    int a = 0, b = 1;
    for (int i = 0; i < count; ++i) {
        co_yield a;
        int next = a + b;
        a = b; b = next;
    }
}
std::vector<int> fibonacci(int n) {
    auto generator = sequence(n);
    std::vector<int> result;
    while (generator.next()) result.push_back(generator.value());
    lab::require(!generator.next(), "结束后再次 next 应安全返回 false");
    return result;
}
}

int main(int argc, char** argv) {
    return lab::run(argc, argv, "20.03", "Coroutines", "斐波那契前十项 0,1,1,2,3,5,8,13,21,34",
        [] { lesson_check::run(reference20::fibonacci); },
        [] { lesson_check::run(practice20::fibonacci); });
}