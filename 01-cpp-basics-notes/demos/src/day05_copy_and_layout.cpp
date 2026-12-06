#include "demo_support.hpp"
#include "lesson_demos.hpp"

#include <algorithm>
#include <cstddef>
#include <utility>

namespace note_demos {

namespace lesson05 {

class IntBuffer {
public:
    explicit IntBuffer(std::size_t size)
        : size_(size), data_(size == 0 ? nullptr : new int[size]{}) {}

    IntBuffer(const IntBuffer& other)
        : IntBuffer(other.size_)
    {
        if (size_ != 0)
            std::copy(other.data_, other.data_ + size_, data_);
    }

    IntBuffer& operator=(const IntBuffer& other)
    {
        if (this != &other) {
            IntBuffer copy(other);
            swap(copy);
        }
        return *this;
    }

    ~IntBuffer() { delete[] data_; }

    void set(std::size_t index, int value)
    {
        if (index >= size_)
            throw std::out_of_range("IntBuffer 下标越界");
        data_[index] = value;
    }

    int get(std::size_t index) const
    {
        if (index >= size_)
            throw std::out_of_range("IntBuffer 下标越界");
        return data_[index];
    }

    std::size_t size() const { return size_; }

    void swap(IntBuffer& other) noexcept
    {
        std::swap(size_, other.size_);
        std::swap(data_, other.data_);
    }

private:
    std::size_t size_;
    int* data_;
};

struct LayoutExample {
    char kind;
    int value;
};

class Counter {
public:
    Counter& set(int value)
    {
        this->value_ = value;
        return *this;
    }
    int value() const { return value_; }
private:
    int value_ = 0;
};

} // namespace lesson05

void day05(std::ostream& out)
{
    heading(out, "this、深拷贝和对象布局");

    lesson05::IntBuffer first(2);
    first.set(0, 10);
    first.set(1, 20);
    lesson05::IntBuffer copy(first);
    copy.set(0, 99);
    require(first.get(0) == 10 && copy.get(0) == 99, "拷贝后两块数据不独立");
    lesson05::IntBuffer assigned(1);
    assigned = first;
    require(assigned.size() == 2 && assigned.get(1) == 20, "赋值运算符错误");

    lesson05::Counter counter;
    counter.set(8).set(13);
    require(counter.value() == 13, "this 链式调用错误");

    out << "深拷贝后：原值=" << first.get(0) << "，副本值=" << copy.get(0)
        << "；this 链式设值=" << counter.value() << '\n';
    out << "LayoutExample 大小=" << sizeof(lesson05::LayoutExample)
        << "，成员偏移=" << offsetof(lesson05::LayoutExample, value)
        << "（具体数值取决于 ABI 对齐规则）。\n";
}

} // namespace note_demos
