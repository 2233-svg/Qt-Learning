#pragma once

// std::move 允许对象被移动；转移动作由移动构造函数完成。
#include <iostream>
#include <memory>
#include <utility>
#include <vector>

namespace article {
class Buffer {
    std::unique_ptr<int> data_;

public:
    explicit Buffer(int value) : data_(new int(value)) {}

    // unique_ptr 的移动构造转移所有权，析构时仍由它负责释放。
    Buffer(Buffer&& other) noexcept : data_(std::move(other.data_)) {}
    const int* data() const { return data_.get(); }
};

inline int run()
{
    Buffer source(42);
    Buffer destination(std::move(source));
    std::cout << "Moved value: " << *destination.data() << '\n';

    std::vector<int> numbers{1, 2, 3};
    std::vector<int> moved(std::move(numbers));
    // 可以读取新容器。原 vector 仍有效，但不能假定它一定为空。
    std::cout << "Moved vector size: " << moved.size() << '\n';
    return 0;
}
}
