// 11.03 移动语义
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <memory>
#include <type_traits>
#include <utility>

#include "exercise.hpp"
#include "check.hpp"

namespace reference11 {
class Resource {
    std::unique_ptr<int> data_;
public:
    explicit Resource(int value) : data_(new int(value)) {}
    Resource(const Resource&) = delete;
    Resource& operator=(const Resource&) = delete;
    Resource(Resource&&) noexcept = default;
    Resource& operator=(Resource&&) noexcept = default;
    bool owns() const { return static_cast<bool>(data_); }
    int value() const { return *data_; }
};
bool move_resource() {
    static_assert(!std::is_copy_constructible<Resource>::value, "禁止复制");
    static_assert(std::is_nothrow_move_constructible<Resource>::value, "移动不抛异常");
    Resource source(42);
    Resource target(std::move(source));
    return !source.owns() && target.value() == 42;
}
}

int main(int argc, char** argv) {
    return lab::run(argc, argv, "11.03", "移动语义", "转移资源 42，源对象失去所有权",
        [] { lesson_check::run(reference11::move_resource); },
        [] { lesson_check::run(practice11::move_resource); });
}