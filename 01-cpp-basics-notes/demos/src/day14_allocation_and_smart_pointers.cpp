#include "demo_support.hpp"
#include "lesson_demos.hpp"

#include <functional>
#include <memory>
#include <new>

namespace note_demos {

namespace lesson14 {

using IntArray = std::unique_ptr<int[]>;

// 注入 allocator，便于演示成功和失败分支；unique_ptr 保证返回数组自动释放。
IntArray allocate_array(std::size_t count,
                        const std::function<IntArray(std::size_t)>& allocator)
{
    IntArray result = allocator(count);
    if (!result)
        throw std::bad_alloc();
    return result;
}

struct Parent;
struct Child {
    // weak_ptr 只观察 Parent，不增加其引用计数，因此不会形成所有权环。
    std::weak_ptr<Parent> parent;
};
struct Parent {
    // Parent 拥有 Child；反向关系使用 weak_ptr 才能在双方离开作用域时释放。
    std::shared_ptr<Child> child;
};

} // namespace lesson14

void day14(std::ostream& out)
{
    heading(out, "new 分配失败、RAII 与智能指针");

    // nothrow new 分配失败时返回空指针；包装函数把它转换成 bad_alloc 异常。
    const auto nothrow_allocator = [](std::size_t count) {
        return lesson14::IntArray(new (std::nothrow) int[count]{});
    };
    auto values = lesson14::allocate_array(3, nothrow_allocator);
    values[0] = 10;
    values[1] = 20;
    values[2] = 30;
    require(values[0] + values[1] + values[2] == 60, "数组分配内容错误");

    // 用可控的失败 allocator 测试异常路径，无需真的耗尽系统内存。
    bool failed_cleanly = false;
    try {
        const auto failing_allocator = [](std::size_t) {
            return lesson14::IntArray{};
        };
        (void)lesson14::allocate_array(3, failing_allocator);
    } catch (const std::bad_alloc&) {
        failed_cleanly = true;
    }
    require(failed_cleanly, "注入的分配失败没有进入错误处理");

    // parent 和 child 用 shared_ptr 拥有正向关系、weak_ptr 观察反向关系。
    // 离开作用域后 parent 释放，weak_ptr::expired() 变为 true。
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
}

} // namespace note_demos
