// 11.10 委托构造
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <string>
#include <utility>

#include "exercise.hpp"
#include "check.hpp"

namespace reference11 {
struct Person {
    std::string name;
    int age;
    std::string city;
    Person(std::string n, int a, std::string c) : name(std::move(n)), age(a), city(std::move(c)) {}
    Person(std::string n, int a) : Person(std::move(n), a, "Beijing") {}
    Person() : Person("Unknown", 0) {}
};
std::string default_person() {
    Person p;
    return p.name + ":" + std::to_string(p.age) + ":" + p.city;
}
}

int main(int argc, char** argv) {
    return lab::run(argc, argv, "11.10", "委托构造", "默认人物 Unknown:0:Beijing",
        [] { lesson_check::run(reference11::default_person); },
        [] { lesson_check::run(practice11::default_person); });
}