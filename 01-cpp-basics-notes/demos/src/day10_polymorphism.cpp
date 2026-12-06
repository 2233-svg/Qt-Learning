#include "demo_support.hpp"
#include "lesson_demos.hpp"

#include <memory>
#include <vector>

namespace note_demos {

namespace lesson10 {

class Shape {
public:
    virtual ~Shape() = default;
    virtual double area() const = 0;
    virtual const char* kind() const = 0;
};

class Circle final : public Shape {
public:
    explicit Circle(double radius) : radius_(radius) {}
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

    std::vector<std::unique_ptr<lesson10::Shape>> shapes;
    shapes.push_back(std::make_unique<lesson10::Circle>(2.0));
    shapes.push_back(std::make_unique<lesson10::Rectangle>(3.0, 4.0));

    double sum = 0.0;
    for (const auto& shape : shapes) {
        sum += shape->area();
        out << shape->kind() << " 面积=" << shape->area() << '\n';
    }
    const auto* circle = dynamic_cast<const lesson10::Circle*>(shapes[0].get());
    require(circle != nullptr && circle->radius() == 2.0, "dynamic_cast 派生类检查失败");
    require(sum > 24.5 && sum < 24.7, "多态面积总和错误");
    const lesson10::StrictConverter converter;
    const lesson10::Converter& base_converter = converter;
    require(base_converter.convert(4) == 8 && base_converter.convert(4.5) == 4,
            "override/重载结果错误");
    out << "通过基类 unique_ptr 释放对象，基类虚析构确保派生析构正确执行。\n";
    out << "override 检查虚函数重写；final 可禁止继续派生；同名参数列表不同的是重载。\n";
    out << "构造函数不能声明为 virtual；析构函数可为 virtual 以支持多态销毁。\n";
    out << "vptr/vtable 是常见 ABI 实现方式，不是标准规定的可检查内存布局。\n";
}

} // namespace note_demos
