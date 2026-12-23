#pragma once

// 补充示例。两个线程用同一把锁保护共享计数。
#include <iostream>
#include <mutex>
#include <thread>

namespace article {
inline int run()
{
    int count = 0;
    std::mutex mutex;
    auto increment = [&] {
        for (int i = 0; i < 1000; ++i) {
            std::lock_guard<std::mutex> lock(mutex);
            ++count; // 作用域结束时自动解锁。
        }
    };

    std::thread first(increment);
    std::thread second(increment);
    first.join();
    second.join(); // 两个线程都结束后才能读最终结果。
    std::cout << "Count: " << count << '\n';
    return 0;
}
}
