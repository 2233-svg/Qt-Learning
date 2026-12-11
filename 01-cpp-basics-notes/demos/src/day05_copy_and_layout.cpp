#include "demo_support.hpp"
#include "lesson_demos.hpp"

#include <algorithm>
#include <cstddef>
#include <utility>

namespace note_demos {

namespace lesson05 {

class IntBuffer {
public:
    // 类拥有一段动态数组；size_ 为 0 时不分配内存。
    explicit IntBuffer(std::size_t size)
        : size_(size), data_(size == 0 ? nullptr : new int[size]{}) {}

    // 深拷贝：副本申请自己的数组，再复制元素，避免两个对象共享同一指针。
    IntBuffer(const IntBuffer& other)
        : IntBuffer(other.size_)
    {
        if (size_ != 0)
            std::copy(other.data_, other.data_ + size_, data_);
    }

    // copy-and-swap：先安全构造副本，再交换资源；异常时原对象保持不变。
    IntBuffer& operator=(const IntBuffer& other)
    {
        if (this != &other) {
            IntBuffer copy(other);
            swap(copy);
        }
        return *this;
    }

    // 析构函数释放本对象拥有的数组。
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
    // 返回引用以支持链式调用；this 明确指向当前对象。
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

    // 修改副本不影响原对象，说明拷贝后两者持有独立的数据。
    lesson05::IntBuffer first(2);
    first.set(0, 10);
    first.set(1, 20);
    lesson05::IntBuffer copy(first);
    copy.set(0, 99);
    require(first.get(0) == 10 && copy.get(0) == 99, "拷贝后两块数据不独立");
    // 赋值运算符也要复制资源，而不仅是复制 data_ 指针。
    lesson05::IntBuffer assigned(1);
    assigned = first;
    require(assigned.size() == 2 && assigned.get(1) == 20, "赋值运算符错误");

    // set 返回 *this，所以可以连续调用。
    lesson05::Counter counter;
    counter.set(8).set(13);
    require(counter.value() == 13, "this 链式调用错误");

    out << "深拷贝后：原值=" << first.get(0) << "，副本值=" << copy.get(0)
        << "；this 链式设值=" << counter.value() << '\n';
    // 编译器可能在成员间插入填充字节；大小与偏移取决于平台 ABI。
    out << "LayoutExample 大小=" << sizeof(lesson05::LayoutExample)
        << "，成员偏移=" << offsetof(lesson05::LayoutExample, value)
        << "（具体数值取决于 ABI 对齐规则）。\n";
}

} // namespace note_demos
