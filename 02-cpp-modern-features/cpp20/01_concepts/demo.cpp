// 20.01 Concepts / requires
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <concepts>
#include <string>

#include "exercise.hpp"
#include "check.hpp"

namespace reference20 {
template<class T> concept Numeric = std::integral<T> || std::floating_point<T>;
template<Numeric T> T add(T a, T b) { return a + b; }
template<class T> concept HasNumericAdd = requires(T a) { add(a,a); };
bool constrained_add() {
    static_assert(HasNumericAdd<int> && HasNumericAdd<double>);
    static_assert(!HasNumericAdd<std::string>);
    return add(1,2) == 3 && add(1.5,2.5) == 4.;
}
}

int main(int argc, char** argv) {
    return lab::run(argc, argv, "20.01", "Concepts / requires", "Numeric 接受整数和浮点，拒绝 string",
        [] { lesson_check::run(reference20::constrained_add); },
        [] { lesson_check::run(practice20::constrained_add); });
}