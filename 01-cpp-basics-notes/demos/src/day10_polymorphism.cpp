#include "demo_support.hpp"
#include "lesson_demos.hpp"

#include <memory>
#include <vector>

// 本节主线：通过基类接口处理不同派生类对象，让运行时类型决定调用哪个实现。
namespace note_demos {

namespace lesson10 {

class Shape {
public:
    // virtual 允许派生类重写函数并在运行时动态分派。
    // 虚析构保证通过 Shape* 销毁派生对象时也会执行派生类析构。
    virtual ~Shape() = default;
    // = 0 是纯虚函数：Shape 只定义接口，不能直接创建 Shape 对象。
    // 派生类必须实现纯虚函数才可成为具体类。
    virtual double area() const = 0;
    virtual const char* kind() const = 0;
};

class Circle final : public Shape {
public:
    // final 禁止再从 Circle 派生，适用于不打算继续扩展的具体类型。
    explicit Circle(double radius) : radius_(radius) {}
    // override 要求签名匹配基类虚函数；拼错参数或 const 会在编译期报错。
    double area() const override { return 3.141592653589793 * radius_ * radius_; }
    const char* kind() const override { return "圆"; }
    double radius() const { return radius_; }
private:
    double radius_;
};

class Rectangle final : public Shape {
public:
    Rectangle(double width, double height) : width_(width), height_(height) {}
    double area() const override { return width_ * height_; }
    const char* kind() const override { return "矩形"; }
private:
    double width_;
    double height_;
};

class Converter {
public:
    virtual ~Converter() = default;
    // int 版本是虚函数，可被派生类重写；double 版本参数不同，是同名重载。
    // 重写看继承层次，重载看参数列表，二者不要混淆。
    virtual int convert(int value) const { return value; }
    int convert(double value) const { return static_cast<int>(value); }
};

class StrictConverter final : public Converter {
public:
    int convert(int value) const override { return value * 2; }
};

} // namespace lesson10

void day10(std::ostream& out)
{
    heading(out, "抽象类、虚函数、动态多态和虚析构");

    // make_unique 构造对象并立刻交给 unique_ptr，比裸 new 更安全且更简洁。
    // unique_ptr 是独占所有权智能指针：对象离开容器/作用域时自动释放，避免手动 delete。
    // 这里用基类 unique_ptr 统一持有 Circle/Rectangle，展示多态集合。
    std::vector<std::unique_ptr<lesson10::Shape>> shapes;
    shapes.push_back(std::make_unique<lesson10::Circle>(2.0));
    shapes.push_back(std::make_unique<lesson10::Rectangle>(3.0, 4.0));

    // shape 的静态类型是 Shape，但实际对象类型不同；virtual 使调用落到各自派生实现。
    double sum = 0.0;
    for (const auto& shape : shapes) {
        sum += shape->area();
        out << shape->kind() << " 面积=" << shape->area() << '\n';
    }
    // get() 借用 unique_ptr 内部裸指针；dynamic_cast 在运行时安全检查真实类型。
    // 转换失败得到 nullptr，因此使用前必须检查；这里只用于演示类型识别。
    const auto* circle = dynamic_cast<const lesson10::Circle*>(shapes[0].get());
    require(circle != nullptr && circle->radius() == 2.0, "dynamic_cast 派生类检查失败");
    require(sum > 24.5 && sum < 24.7, "多态面积总和错误");
    // 基类引用调用 int 版本时动态分派到 StrictConverter；double 版本没有被重写，只是重载。
    const lesson10::StrictConverter converter;
    const lesson10::Converter& base_converter = converter;
    require(base_converter.convert(4) == 8 && base_converter.convert(4.5) == 4,
            "override/重载结果错误");
    out << "通过基类 unique_ptr 释放对象，基类虚析构确保派生析构正确执行。\n";
    out << "override 检查虚函数重写；final 可禁止继续派生；同名参数列表不同的是重载。\n";
    out << "构造函数不能声明为 virtual；析构函数可为 virtual 以支持多态销毁。\n";
    out << "vptr/vtable 是常见 ABI 实现方式，不是标准规定的可检查内存布局。\n";

    // TODO：新增 Triangle 类实现 area()/kind()，加入 shapes 并检查总面积。
    // TODO：暂时去掉 Shape 的 virtual 析构，在基类析构中打印，观察为何多态删除危险。
    // TODO：给 Converter 增加一个 virtual convert(string) 重载，再分别重写和重载它。
}

} // namespace note_demos
