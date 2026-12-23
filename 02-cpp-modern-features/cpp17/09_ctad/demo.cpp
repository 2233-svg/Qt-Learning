// 17.09 类模板参数推导
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <tuple>
#include <type_traits>
#include <utility>
#include <vector>

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference17 {
int deduced_container() {
    // 类模板参数推导（CTAD）根据构造参数补出尖括号里的类型。这里推导为 pair<int, string>。
    std::pair pair{1, std::string("hello")};
    // tuple 可以保存多个不同类型的值，这里推导为 tuple<int, double, string>。
    std::tuple tuple{1,2.0,std::string("hi")};
    std::vector values{1,2,3};
    // decltype 取 values 的类型，static_assert 在编译期确认它是 vector<int>。
    static_assert(std::is_same_v<decltype(values),std::vector<int>>);
    // pair.first 取 pair 的第一个成员，get<0> 取 tuple 的第一个元素。
    lab::equal(pair.first + std::get<0>(tuple), 2, "CTAD 检查");
    return static_cast<int>(values.size());
}
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "17.09", "类模板参数推导", "vector{1,2,3} 推导成 vector<int>",
        [] { lesson_check::run(reference17::deduced_container); },
        [] { lesson_check::run(practice17::deduced_container); });
}
