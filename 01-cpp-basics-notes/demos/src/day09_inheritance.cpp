#include "demo_support.hpp"
#include "lesson_demos.hpp"

#include <string>
#include <type_traits>
#include <utility>

// 本节路线：public/protected/private 继承 -> 多继承菱形 -> virtual 共享基类子对象。
namespace note_demos {

namespace lesson09 {

class Person {
public:
    // 按值接收 name 后 move 给成员：支持左值复制，也支持临时 string 转移资源。
    explicit Person(std::string name) : name_(std::move(name)) {}
    const std::string& name() const { return name_; }

private:
    std::string name_;
};

// Student 和 Worker 都 virtual 继承 Person，避免菱形结构里出现两份 Person 子对象。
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
    // 虚基类由最派生类 TeachingAssistant 负责初始化；中间类的 Person 初始化会被忽略。
    explicit TeachingAssistant(std::string name) : Person(std::move(name)) {}
};

struct PublicRecord {
    // struct 的默认成员访问权限是 public；class 的默认成员访问权限是 private。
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
    // protected 可由派生类成员访问，但外部普通代码不能直接访问。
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

    // 菱形继承结构：TeachingAssistant 同时继承 Student 和 Worker，两者又继承 Person。
    lesson09::TeachingAssistant person("小陈");
    lesson09::Person* common_base = &person;
    require(common_base->name() == "小陈", "虚继承没有共享共同基类子对象");
    require(person.Student::name() == "小陈" && person.Worker::name() == "小陈",
            "Student/Worker 没有访问到共享 Person");
    // public 继承保持“is-a”关系并允许外部转成基类指针；protected/private 继承收紧该可见性。
    // static_assert 在编译期检查这些类型转换是否允许，不需要运行程序。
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
    // 子类可访问 public/protected 基类成员；private 基类成员不能由子类直接访问。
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

    // TODO：把 Student 与 Worker 改为普通 public 继承，写代码展示产生的二义性。
    // TODO：分别尝试从外部访问 AccessBase 的 public_value/protected_value/private_value，记录编译结果。
    // TODO：给 Person 增加一个带参构造参数，比较虚基类由中间类和最派生类初始化的差别。
}

} // namespace note_demos
