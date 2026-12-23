// 20.01 Concepts / requires
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <concepts>
#include <string>

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference20 {
// concept 给一组编译期类型条件起名。Numeric<T> 在 T 是整数或浮点类型时成立。
template<class T> concept Numeric = std::integral<T> || std::floating_point<T>;
// template<Numeric T> 要求实参推导出来的 T 满足 Numeric，才允许调用这个 add。
template<Numeric T> T add(T a, T b) { return a + b; }
// requires 中的 a 用来写检查表达式。这里仅检查 add(a,a) 能否编译，不会调用 add。
template<class T> concept HasNumericAdd = requires(T a) { add(a,a); };
bool constrained_add() {
    static_assert(HasNumericAdd<int> && HasNumericAdd<double>);
    static_assert(!HasNumericAdd<std::string>);
    return add(1,2) == 3 && add(1.5,2.5) == 4.;
}
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "20.01", "Concepts / requires", "Numeric 接受整数和浮点，拒绝 string",
        [] { lesson_check::run(reference20::constrained_add); },
        [] { lesson_check::run(practice20::constrained_add); });
}
