#include "demo_support.hpp"
#include "lesson_demos.hpp"

#include <functional>
#include <memory>
#include <new>

// 本节路线：分配失败处理 -> unique_ptr 的自动释放 -> shared_ptr/weak_ptr 的所有权关系。
namespace note_demos {

namespace lesson14 {

// using 为复杂类型起别名；IntArray 比反复书写 unique_ptr<int[]> 更易读。
using IntArray = std::unique_ptr<int[]>;

// std::function 包装可调用对象，使分配策略可传入、替换和测试。
// 若无需运行时替换策略，模板或直接传 lambda 通常能避免 std::function 的类型擦除开销。
// 返回 unique_ptr 数组，让调用者获得所有权并在离开作用域时自动释放。
IntArray allocate_array(std::size_t count,
                        const std::function<IntArray(std::size_t)>& allocator)
{
    // 执行传入的分配策略；nothrow new 失败返回空指针，所以这里显式检查。
    IntArray result = allocator(count);
    if (!result)
        throw std::bad_alloc();
    return result;
}

struct Parent;
struct Child {
    // weak_ptr 是非拥有型观察者，不增加 Parent 的引用计数，避免 shared_ptr 环形引用。
    std::weak_ptr<Parent> parent;
};
struct Parent {
    // shared_ptr 表示共享所有权；最后一个 shared_ptr 消失时对象才被销毁。
    std::shared_ptr<Child> child;
};

} // namespace lesson14

void day14(std::ostream& out)
{
    heading(out, "new 分配失败、RAII 与智能指针");

    // [] 是无捕获 lambda：不读取外部变量，接收 count 并返回数组所有权。
    // new (std::nothrow) 在失败时返回 nullptr 而非抛异常；{} 将数组元素初始化为 0。
    // 本例把空指针转换成 bad_alloc，使失败由异常路径统一处理。
    const auto nothrow_allocator = [](std::size_t count) {
        return lesson14::IntArray(new (std::nothrow) int[count]{});
    };
    auto values = lesson14::allocate_array(3, nothrow_allocator);
    values[0] = 10;
    values[1] = 20;
    values[2] = 30;
    require(values[0] + values[1] + values[2] == 60, "数组分配内容错误");

    // lambda 是匿名可调用对象；此 lambda 固定返回空 unique_ptr，确定性模拟分配失败。
    // 用可控失败测试异常，不需要真的耗尽系统内存。
    bool failed_cleanly = false;
    try {
        const auto failing_allocator = [](std::size_t) {
            return lesson14::IntArray{};
        };
        (void)lesson14::allocate_array(3, failing_allocator);
    } catch (const std::bad_alloc&) {
        // bad_alloc 表示动态内存分配失败；按引用捕获避免复制异常对象。
        failed_cleanly = true;
    }
    require(failed_cleanly, "注入的分配失败没有进入错误处理");

    // parent 通过 shared_ptr 拥有 child，child 用 weak_ptr 观察 parent，避免相互拥有。
    // expired() 检查观察对象是否已销毁；weak_ptr 自身不延长对象生命周期。
    std::weak_ptr<lesson14::Parent> observer;
    {
        auto parent = std::make_shared<lesson14::Parent>();
        auto child = std::make_shared<lesson14::Child>();
        parent->child = child;
        child->parent = parent;
        observer = child->parent;
        require(!observer.expired(), "weak_ptr 不应拥有 parent");
    }
    require(observer.expired(), "weak_ptr 不应阻止 parent 释放");
    out << "nothrow 数组内容和失败分支都已检查；unique_ptr 离开作用域自动释放。\n";
    out << "child 用 weak_ptr 指回 parent，避免 shared_ptr 循环引用。\n";

    // TODO：写一个 unique_ptr<int> 管理单个 int，并验证离开作用域会自动销毁。
    // TODO：把 child->parent 改成 shared_ptr，画出引用计数为什么无法归零，再恢复 weak_ptr。
    // TODO：让 allocate_array 检查 count == 0，并决定空数组应返回空指针还是有效空对象。
}

} // namespace note_demos
