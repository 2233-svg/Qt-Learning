// 17.09 类模板参数推导
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <tuple>
#include <type_traits>
#include <utility>
#include <vector>

#include "exercise.hpp"
#include "check.hpp"

namespace reference17 {
int deduced_container() {
    std::pair pair{1, std::string("hello")};
    std::tuple tuple{1,2.0,std::string("hi")};
    std::vector values{1,2,3};
    static_assert(std::is_same_v<decltype(values),std::vector<int>>);
    lab::equal(pair.first + std::get<0>(tuple), 2, "CTAD 检查");
    return static_cast<int>(values.size());
}
}

int main(int argc, char** argv) {
    return lab::run(argc, argv, "17.09", "类模板参数推导", "vector{1,2,3} 推导成 vector<int>",
        [] { lesson_check::run(reference17::deduced_container); },
        [] { lesson_check::run(practice17::deduced_container); });
}