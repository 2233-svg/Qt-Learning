#include "demo_support.hpp"
#include "lesson_demos.hpp"

#include <algorithm>
#include <cstddef>
#include <stdexcept>
#include <utility>

// 本节主线：类拥有动态内存时，拷贝必须复制资源，析构必须释放资源。
// 先读 IntBuffer 的成员和构造/析构，再读拷贝赋值，最后看 this 与对象布局。
namespace note_demos {

namespace lesson05 {

class IntBuffer {
public:
    // std::size_t 是表示对象大小/元素个数的无符号整数类型，定义在 <cstddef>。
    // 用它表示长度可与 sizeof 和容器 size() 的类型匹配；它不能表示负数。
    // explicit 防止把一个整数意外隐式转换成 IntBuffer，例如 IntBuffer b = 4;。
    explicit IntBuffer(std::size_t size)
        // 初始化列表先保存长度，再分配相同数量的 int。
        // 三元运算符 condition ? a : b：长度为 0 时选 nullptr，否则执行 new[]。
        // new int[size]{} 创建动态数组并将每个 int 初始化为 0；data_ 拥有这段内存。
        : size_(size), data_(size == 0 ? nullptr : new int[size]{}) {}

    // : IntBuffer(other.size_) 是委托构造：先调用本类另一个构造函数，复用分配/初始化逻辑。
    // 随后做深拷贝：复制元素内容到独立数组。
    // 只复制指针会让两个对象共享内存，析构时可能重复释放。
    IntBuffer(const IntBuffer& other)
        : IntBuffer(other.size_)
    {
        // std::copy(first, last, destination) 复制半开区间 [first, last)。
        // 长度为 0 时跳过，避免对空指针做指针运算。
        if (size_ != 0)
            std::copy(other.data_, other.data_ + size_, data_);
    }

    // 拷贝赋值处理“已存在对象 = 另一个对象”；返回引用可支持 a = b = c。
    // copy-and-swap：先构造副本，再交换资源；复制失败时原对象保持不变。
    IntBuffer& operator=(const IntBuffer& other)
    {
        // 自赋值时跳过复制可减少一次分配；copy-and-swap 即使不判断也能保持安全。
        if (this != &other) {
            IntBuffer copy(other);
            swap(copy);
        }
        return *this;
    }

    // 对象生命周期结束时释放数组；new[] 必须与 delete[] 配对。
    ~IntBuffer() { delete[] data_; }

    // 下标先做范围检查，防止越界访问导致未定义行为。
    // out_of_range 是标准异常类型，表示索引超过有效范围。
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

    // 返回长度值，不暴露内部指针，也不允许调用者直接修改长度。
    std::size_t size() const { return size_; }

    // 交换两个对象的资源；std::swap 交换值，noexcept 是不抛异常承诺，便于安全组合操作。
    void swap(IntBuffer& other) noexcept
    {
        std::swap(size_, other.size_);
        std::swap(data_, other.data_);
    }

private:
    // 类的不变量：size_ 为 0 时 data_ 为空；否则 data_ 指向 size_ 个 int。
    std::size_t size_;
    int* data_;
};

struct LayoutExample {
    char kind;
    int value;
};

class Counter {
public:
    // this 是指向当前对象的指针；this->value_ 表示当前对象的成员。
    // 返回 *this（当前对象本身的引用）让 set(8).set(13) 连续作用于同一对象。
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

    // 修改副本不影响原对象，说明深拷贝后两个对象持有独立数组。
    lesson05::IntBuffer first(2);
    first.set(0, 10);
    first.set(1, 20);
    lesson05::IntBuffer copy(first);
    copy.set(0, 99);
    require(first.get(0) == 10 && copy.get(0) == 99, "拷贝后两块数据不独立");
    // 赋值也必须复制资源；目标对象原来长度为 1，现在变成与 first 相同。
    lesson05::IntBuffer assigned(1);
    assigned = first;
    require(assigned.size() == 2 && assigned.get(1) == 20, "赋值运算符错误");

    // set 返回 *this，所以可以连续调用。
    lesson05::Counter counter;
    counter.set(8).set(13);
    require(counter.value() == 13, "this 链式调用错误");

    out << "深拷贝后：原值=" << first.get(0) << "，副本值=" << copy.get(0)
        << "；this 链式设值=" << counter.value() << '\n';
    // offsetof 给出标准布局类型中成员相对对象起点的偏移。
    // 编译器可为对齐插入填充字节，所以大小/偏移会受平台 ABI 影响。
    out << "LayoutExample 大小=" << sizeof(lesson05::LayoutExample)
        << "，成员偏移=" << offsetof(lesson05::LayoutExample, value)
        << "（具体数值取决于 ABI 对齐规则）。\n";

    // TODO：增加 fill(value)，将缓冲区的所有元素设成同一个值。
    // TODO：实现移动构造/移动赋值：转移 data_，并把源对象设为空状态。
    // TODO：暂时删掉拷贝构造函数，观察测试如何变化，再用 Rule of Three 解释原因。
}

} // namespace note_demos
