// 11.02 智能指针
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <iostream>
#include <memory>
#include <utility>

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference11 {
bool ownership() {
    // unique_ptr 独占 new 创建的整数，持有它的指针销毁时会自动释放整数。
    std::unique_ptr<int> first(new int(42)); // make_unique 从 C++14 起可用。
    std::cout << "unique_ptr 转移前：first=" << *first << '\n';
    // std::move 让移动构造可用，unique_ptr 的移动构造接管资源，并将 first 置空。
    auto second = std::move(first);
    std::cout << "unique_ptr 转移后：first 为空=" << std::boolalpha << !first
              << "，second=" << *second << '\n';

    // make_shared 创建整数和第一个共享所有者。weak_ptr 只观察对象，赋值给它不会增加 use_count。
    auto shared = std::make_shared<int>(7);
    std::weak_ptr<int> observer = shared;
    std::cout << "shared_ptr 初始：值=" << *shared
              << "，use_count=" << shared.use_count() << '\n';
    {
        // 复制 shared_ptr 增加一个所有者。多个所有者访问的是同一个整数。
        auto copy = shared;
        lab::require(copy.use_count() == 2, "共享计数应为 2");
        const auto count_after_copy = copy.use_count();
        // lock 在对象还活着时返回一个新的 shared_ptr。对象已销毁时返回空指针。
        auto locked = observer.lock();
        lab::require(locked && *locked == 7, "weak_ptr 应能锁定存活对象");
        std::cout << "复制 shared_ptr 后：use_count=" << count_after_copy
                  << "；weak_ptr.lock() 临时持有后：use_count=" << copy.use_count()
                  << "，锁定成功=" << static_cast<bool>(locked)
                  << "，读取值=" << *locked << '\n';
    }
    std::cout << "副本离开作用域后：use_count=" << shared.use_count() << '\n';
    // reset 放弃当前所有权。这里它是最后一个所有者，整数被销毁，observer 随即过期。
    shared.reset();
    std::cout << "shared_ptr reset 后：weak_ptr.expired=" << observer.expired() << '\n';

    return !first && *second == 42 && observer.expired();
}
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "11.02", "智能指针", "观察独占转移、共享计数和弱引用过期",
        [] { lesson_check::run(reference11::ownership); },
        [] { lesson_check::run(practice11::ownership); });
}
