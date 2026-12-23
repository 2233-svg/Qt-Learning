#pragma once

// 对比独占所有权、共享所有权和弱引用。
#include <iostream>
#include <memory>
#include <utility>

namespace article {
inline int run()
{
    std::unique_ptr<int> owner(new int(10)); // make_unique 从 C++14 起可用。
    auto moved = std::move(owner);          // 转移所有权，owner 变为空。
    std::cout << "Unique value: " << *moved << '\n';

    auto shared = std::make_shared<int>(20);
    auto secondOwner = shared;
    std::weak_ptr<int> observer = shared; // 观察者本身不会增加所有者数量。
    std::cout << "Shared owners: " << shared.use_count() << '\n';
    if (auto borrowed = observer.lock()) {
        std::cout << "Observed value: " << *borrowed << '\n';
    }
    shared.reset();
    secondOwner.reset();
    std::cout << "Expired: " << std::boolalpha << observer.expired() << '\n';
    return 0;
}
}
