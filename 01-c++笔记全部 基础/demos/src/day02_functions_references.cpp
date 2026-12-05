#include "demo_support.hpp"
#include "lesson_demos.hpp"

#include <string>

namespace note_demos {

namespace lesson02 {
int add(int left, int right = 0)
{
    return left + right;
}

std::string describe(int value)
{
    return "整数:" + std::to_string(value);
}

std::string describe(const std::string& value)
{
    return "文本:" + value;
}

void swap_values(int& left, int& right)
{
    const int temp = left;
    left = right;
    right = temp;
}

void point_to(int*& pointer, int& target)
{
    pointer = &target;
}
} // namespace lesson02

void day02(std::ostream& out)
{
    heading(out, "默认实参、重载、引用与指针");

    require(lesson02::add(7, 5) == 12 && lesson02::add(7) == 7,
            "默认实参检查失败");
    require(lesson02::describe(42) == "整数:42", "整数重载错误");
    require(lesson02::describe(std::string("C++")) == "文本:C++", "string 重载错误");

    int left = 3;
    int right = 9;
    int& alias = left;
    alias = 4;
    lesson02::swap_values(left, right);
    require(left == 9 && right == 4, "引用别名或引用传递错误");

    const int& temporary_view = left + right;
    require(temporary_view == 13, "常量引用绑定临时值失败");

    int* selected = &left;
    lesson02::point_to(selected, right);
    int array_values[3]{2, 4, 6};
    int (&array_alias)[3] = array_values;
    require(selected == &right && array_alias[2] == 6
                && sizeof(array_alias) / sizeof(array_alias[0]) == 3,
            "指针引用重新指向或数组引用保留长度失败");

    int stack_value = 11;
    int* heap_value = new int(17);
    require(*heap_value == 17, "new 后的堆对象读取错误");
    out << "重载：" << lesson02::describe(42) << " / "
        << lesson02::describe(std::string("C++")) << '\n';
    out << "引用交换后：" << left << ", " << right
        << "；栈值=" << stack_value << "；动态值=" << *heap_value << '\n';
    out << "指针引用可改写指针目标；数组引用保留完整数组类型和长度。\n";
    delete heap_value;
    heap_value = nullptr;
    require(heap_value == nullptr, "delete 后应显式置空演示指针");
    out << "释放动态对象后指针设为 nullptr；实际项目优先用 RAII 管理资源。\n";
}

} // namespace note_demos
