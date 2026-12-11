#include "demo_support.hpp"
#include "lesson_demos.hpp"

#include <string>
#include <type_traits>
#include <utility>

namespace note_demos {

namespace lesson09 {

class Person {
public:
    explicit Person(std::string name) : name_(std::move(name)) {}
    const std::string& name() const { return name_; }

private:
    std::string name_;
};

// 两个分支都虚继承 Person，TeachingAssistant 最终只含一个共享 Person 子对象。
class Student : virtual public Person {
public:
    Student() : Person("未指定") {}
};

class Worker : virtual public Person {
public:
    Worker() : Person("未指定") {}
};

class TeachingAssistant final : public Student, public Worker {
public:
    // 虚基类由最派生类负责初始化，所以在此处给 Person 传入姓名。
    explicit TeachingAssistant(std::string name) : Person(std::move(name)) {}
};

struct PublicRecord {
    // struct 默认 public；若改为 class，未写访问标记的成员默认 private。
    int value = 1;
};

class PrivateRecord {
    int value_ = 1;
public:
    int value() const { return value_; }
};

class AccessBase {
public:
    int public_value = 1;
protected:
    // 派生类可访问 protected，外部代码不能直接访问。
    int protected_value = 2;
private:
    int private_value = 3;
};

class PublicChild : public AccessBase {
public:
    int inherited_protected() const { return protected_value; }
};

class ProtectedChild : protected AccessBase {
public:
    int inherited_public() const { return public_value; }
};

class PrivateChild : private AccessBase {
public:
    int inherited_public() const { return public_value; }
};

} // namespace lesson09

void day09(std::ostream& out)
{
    heading(out, "继承访问、构造规则和菱形继承");

    // 菱形结构：TeachingAssistant -> Student/Worker -> Person。
    lesson09::TeachingAssistant person("小陈");
    lesson09::Person* common_base = &person;
    require(common_base->name() == "小陈", "虚继承没有共享共同基类子对象");
    require(person.Student::name() == "小陈" && person.Worker::name() == "小陈",
            "Student/Worker 没有访问到共享 Person");
    // static_assert 在编译期比较三种继承对外部指针转换的可见性。
    static_assert(std::is_same<decltype(lesson09::PublicRecord::value), int>::value,
                  "struct 成员声明检查");
    static_assert(std::is_convertible<lesson09::PublicChild*, lesson09::AccessBase*>::value,
                  "public 继承保留外部基类转换");
    static_assert(!std::is_convertible<lesson09::ProtectedChild*, lesson09::AccessBase*>::value,
                  "protected 继承禁止外部基类转换");
    static_assert(!std::is_convertible<lesson09::PrivateChild*, lesson09::AccessBase*>::value,
                  "private 继承禁止外部基类转换");

    lesson09::PublicRecord record;
    lesson09::PrivateRecord hidden;
    require(record.value == hidden.value(), "struct/class 默认访问演示失败");
    // 成员函数中的 protected 访问合法；private 基类成员本身仍不能被派生类访问。
    const lesson09::PublicChild public_child;
    const lesson09::ProtectedChild protected_child;
    const lesson09::PrivateChild private_child;
    require(public_child.inherited_protected() == 2
                && protected_child.inherited_public() == 1
                && private_child.inherited_public() == 1,
            "继承访问控制演示失败");
    out << person.name() << " 同时是 Student 和 Worker；虚继承只保留一个 Person 子对象。\n";
    out << "struct 默认 public、class 默认 private；两者都能有成员函数和构造函数。\n";
    out << "public/protected/private 继承会改变基类接口对外可见性；private 成员不被派生类直接访问。\n";
}

} // namespace note_demos
