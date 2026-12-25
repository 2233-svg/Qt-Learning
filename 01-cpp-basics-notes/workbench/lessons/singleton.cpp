// 学习目标：通过引用比较两次访问是否返回同一个对象。
// 动手实验：把第二次增加的数量改为 4，观察两处读到的值。
// 运行前预测：两个函数调用会各创建一份静态对象吗？
// 验收：两次地址比较相同，默认累计值为 3。

#include "lesson_trace.hpp"

struct Settings { int visits=0; };
Settings& settings() { static Settings instance; return instance; }
int main() {
    Settings& first=settings(); ++first.visits;
    Settings& second=settings(); second.visits+=2;
    lesson::step("同一个实例", {{"同一地址",lesson::yes(&first==&second)},
        {"first.visits",lesson::number(first.visits)}, {"second.visits",lesson::number(second.visits)}});
}
