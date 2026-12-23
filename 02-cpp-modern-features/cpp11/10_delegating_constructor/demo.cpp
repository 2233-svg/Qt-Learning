// 11.10 委托构造
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <string>
#include <utility>

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference11 {
struct Person {
    std::string name;
    int age;
    std::string city;
    // 三参数构造负责初始化成员。std::move 让成员字符串可以从按值传入的参数移动构造。
    Person(std::string n, int a, std::string c) : name(std::move(n)), age(a), city(std::move(c)) {}
    // : Person(...) 委托给同一类的另一个构造函数。默认构造先补姓名和年龄，再由两参数版本补城市。
    Person(std::string n, int a) : Person(std::move(n), a, "Beijing") {}
    Person() : Person("Unknown", 0) {}
};
std::string default_person() {
    Person p;
    return p.name + ":" + std::to_string(p.age) + ":" + p.city;
}
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "11.10", "委托构造", "默认人物 Unknown:0:Beijing",
        [] { lesson_check::run(reference11::default_person); },
        [] { lesson_check::run(practice11::default_person); });
}
