// 11.02 智能指针
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <iostream>
#include <memory>
#include <utility>

#include "exercise.hpp"
#include "check.hpp"

namespace reference11 {
bool ownership() {
    std::unique_ptr<int> first(new int(42)); // make_unique 从 C++14 起可用。
    std::cout << "unique_ptr 转移前：first=" << *first << '\n';
    auto second = std::move(first);
    std::cout << "unique_ptr 转移后：first 为空=" << std::boolalpha << !first
              << "，second=" << *second << '\n';

    auto shared = std::make_shared<int>(7);
    std::weak_ptr<int> observer = shared;
    std::cout << "shared_ptr 初始：值=" << *shared
              << "，use_count=" << shared.use_count() << '\n';
    {
        auto copy = shared;
        lab::require(copy.use_count() == 2, "共享计数应为 2");
        const auto count_after_copy = copy.use_count();
        auto locked = observer.lock();
        lab::require(locked && *locked == 7, "weak_ptr 应能锁定存活对象");
        std::cout << "复制 shared_ptr 后：use_count=" << count_after_copy
                  << "；weak_ptr.lock() 临时持有后：use_count=" << copy.use_count()
                  << "，锁定成功=" << static_cast<bool>(locked)
                  << "，读取值=" << *locked << '\n';
    }
    std::cout << "副本离开作用域后：use_count=" << shared.use_count() << '\n';
    shared.reset();
    std::cout << "shared_ptr reset 后：weak_ptr.expired=" << observer.expired() << '\n';

    return !first && *second == 42 && observer.expired();
}
}

int main(int argc, char** argv) {
    return lab::run(argc, argv, "11.02", "智能指针", "观察独占转移、共享计数和弱引用过期",
        [] { lesson_check::run(reference11::ownership); },
        [] { lesson_check::run(practice11::ownership); });
}
