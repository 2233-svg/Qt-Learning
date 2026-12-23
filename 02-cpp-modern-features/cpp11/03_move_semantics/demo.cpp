// 11.03 移动语义
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <memory>
#include <type_traits>
#include <utility>

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference11 {
class Resource {
    std::unique_ptr<int> data_;
public:
    // explicit 要求显式构造 Resource，冒号后的初始化列表把新分配的整数交给 data_ 管理。
    explicit Resource(int value) : data_(new int(value)) {}
    // 删除拷贝构造和拷贝赋值，编译器会拒绝这两种调用。
    Resource(const Resource&) = delete;
    Resource& operator=(const Resource&) = delete;
    // Resource&& 接收可移动的对象。= default 让编译器按成员移动，noexcept 声明移动不会抛异常。
    Resource(Resource&&) noexcept = default;
    Resource& operator=(Resource&&) noexcept = default;
    bool owns() const { return static_cast<bool>(data_); }
    int value() const { return *data_; }
};
bool move_resource() {
    // static_assert 在编译期检查条件。type_traits 的 ::value 是对应类型性质的布尔值。
    static_assert(!std::is_copy_constructible<Resource>::value, "禁止复制");
    static_assert(std::is_nothrow_move_constructible<Resource>::value, "移动不抛异常");
    Resource source(42);
    // std::move 使这里调用 Resource 的移动构造。移动 unique_ptr 后，source 为空，target 持有 42。
    Resource target(std::move(source));
    return !source.owns() && target.value() == 42;
}
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "11.03", "移动语义", "转移资源 42，源对象失去所有权",
        [] { lesson_check::run(reference11::move_resource); },
        [] { lesson_check::run(practice11::move_resource); });
}
