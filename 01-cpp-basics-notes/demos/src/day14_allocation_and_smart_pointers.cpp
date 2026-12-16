#include <iostream>
#include <memory>
#include <new>
#include <utility>

void day14()
{
    // 1. 普通 new：失败抛 bad_alloc；new[] 必须配对 delete[]。
    try {
        int* values = new int[3]{1, 2, 3};
        std::cout << values[0] << ' ' << values[2] << '\n'; // 1 3
        delete[] values;
    } catch (const std::bad_alloc&) {
        std::cout << "allocation failed\n";
    }

    // nothrow new：分配失败返回 nullptr。
    int* p = new (std::nothrow) int(8);
    if (p) {
        std::cout << *p << '\n'; // 通常为 8。
        delete p;
    } else {
        std::cout << "allocation failed\n";
    }
    // TODO：用 int* failed = nullptr 模拟失败，写 if/else；不要耗尽真实内存。

    // 2. unique_ptr 独占对象；离开作用域自动 delete，移动后原指针为空。
    auto first = std::make_unique<int>(10);
    auto second = std::move(first);
    std::cout << (first == nullptr) << ' ' << *second << '\n'; // 1 10
    // auto copy = second; // 编译错误：不能复制 unique_ptr。
    // TODO：用 make_unique<int[]>(3) 创建并填充数组。

    // 3. shared_ptr 共享所有权；weak_ptr 观察对象，不增加强引用计数。
    std::weak_ptr<int> observer;
    {
        auto owner = std::make_shared<int>(20);
        observer = owner;
        {
            auto copy = owner;
            std::cout << owner.use_count() << '\n'; // 2
        }
        std::cout << owner.use_count() << '\n'; // 1
        if (auto locked = observer.lock()) // 存活时临时取得共享所有权。
            std::cout << *locked << '\n'; // 20
    }
    std::cout << observer.expired() << '\n'; // 1，最后一个 shared_ptr 已销毁。
    // TODO：在 owner 销毁后调用 lock()，打印返回指针是否为空。
    // TODO：画出 A/B 互持 shared_ptr 的计数；将回指改成 weak_ptr，解释为何不再循环拥有。
}

#ifndef CPP_NOTES_COMBINED
int main() { day14(); }
#endif
