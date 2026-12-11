#include "demo_support.hpp"
#include "lesson_demos.hpp"

#include <string>

// 本节路线：函数调用 -> 重载选择 -> 引用修改对象 -> 指针/数组引用 -> 动态内存。
namespace note_demos {

namespace lesson02 {
// right = 0 是默认实参：调用时省略第二个参数才使用 0；它让简单调用更短。
int add(int left, int right = 0)
{
    return left + right;
}

// 参数类型不同，所以 describe 构成重载；编译器按实参类型选择版本。
// to_string 将整数变成文本，方便与 string 拼接。
std::string describe(int value)
{
    return "整数:" + std::to_string(value);
}

std::string describe(const std::string& value)
{
    return "文本:" + value;
}

// int& 是左值引用参数：它不复制变量，而是作为调用者变量的别名，因此能修改原值。
void swap_values(int& left, int& right)
{
    const int temp = left;
    left = right;
    right = temp;
}

// int*& 是“指向 int 的指针的引用”：函数可以改变调用者手中指针的指向。
void point_to(int*& pointer, int& target)
{
    pointer = &target;
}
} // namespace lesson02

void day02(std::ostream& out)
{
    heading(out, "默认实参、重载、引用与指针");

    // add(7) 等价于 add(7, 0)，这里用两次调用对比默认实参。
    require(lesson02::add(7, 5) == 12 && lesson02::add(7) == 7,
            "默认实参检查失败");
    // 编译器根据参数类型选择重载；显式构造 string 也让调用意图更清楚。
    require(lesson02::describe(42) == "整数:42", "整数重载错误");
    require(lesson02::describe(std::string("C++")) == "文本:C++", "string 重载错误");

    // 引用必须在声明时绑定对象，之后不能改绑。alias 与 left 是同一个 int 的两个名字。
    int left = 3;
    int right = 9;
    int& alias = left;
    alias = 4;
    lesson02::swap_values(left, right);
    require(left == 9 && right == 4, "引用别名或引用传递错误");

    // const 引用可绑定临时计算结果并延长它的生命周期；适合避免复制又不允许修改数据。
    const int& temporary_view = left + right;
    require(temporary_view == 13, "常量引用绑定临时值失败");

    // selected 是可改指向的指针；传入指针引用后，point_to 能把它改为指向 right。
    // int (&array_alias)[3] 读作“array_alias 是含 3 个 int 的数组的引用”。
    // 括号让 & 先和名字结合；与 int* 不同，数组引用保留长度且不复制数组。
    int* selected = &left;
    lesson02::point_to(selected, right);
    int array_values[3]{2, 4, 6};
    int (&array_alias)[3] = array_values;
    require(selected == &right && array_alias[2] == 6
                && sizeof(array_alias) / sizeof(array_alias[0]) == 3,
            "指针引用重新指向或数组引用保留长度失败");

    // new 在动态存储区创建 int 并返回指针；手动管理时必须配对 delete，否则会泄漏。
    // 现代代码优先使用 unique_ptr 自动释放，减少忘记释放、重复释放等错误。
    int stack_value = 11;
    int* heap_value = new int(17);
    require(*heap_value == 17, "new 后的堆对象读取错误");
    out << "重载：" << lesson02::describe(42) << " / "
        << lesson02::describe(std::string("C++")) << '\n';
    out << "引用交换后：" << left << ", " << right
        << "；栈值=" << stack_value << "；动态值=" << *heap_value << '\n';
    out << "指针引用可改写指针目标；数组引用保留完整数组类型和长度。\n";
    delete heap_value;
    // delete 后把悬空指针设为空，避免误用；这不会替代资源所有权管理。
    heap_value = nullptr;
    require(heap_value == nullptr, "delete 后应显式置空演示指针");
    out << "释放动态对象后指针设为 nullptr；实际项目优先用 RAII 管理资源。\n";

    // TODO：给 add 增加默认值为 1 的参数，写两种调用验证默认实参。
    // TODO：写一个接收 const string& 的函数，并说明只读文本为何常用常量引用传递。
    // TODO：用 unique_ptr<int> 重写 heap_value 示例，让离开作用域自动释放内存。
}

} // namespace note_demos
