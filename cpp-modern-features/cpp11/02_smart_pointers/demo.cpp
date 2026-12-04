// 11.02 智能指针
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <memory>
#include <utility>

#include "exercise.hpp"
#include "check.hpp"

namespace reference11 {
bool ownership() {
    std::unique_ptr<int> first(new int(42)); // make_unique 从 C++14 起可用。
    auto second = std::move(first);
    auto shared = std::make_shared<int>(7);
    std::weak_ptr<int> observer = shared;
    {
        auto copy = shared;
        lab::require(copy.use_count() == 2, "共享计数应为 2");
        lab::require(*observer.lock() == 7, "weak_ptr 应能锁定存活对象");
    }
    shared.reset();
    return !first && *second == 42 && observer.expired();
}
}

int main(int argc, char** argv) {
    return lab::run(argc, argv, "11.02", "智能指针", "观察独占转移、共享计数和弱引用过期",
        [] { lesson_check::run(reference11::ownership); },
        [] { lesson_check::run(practice11::ownership); });
}