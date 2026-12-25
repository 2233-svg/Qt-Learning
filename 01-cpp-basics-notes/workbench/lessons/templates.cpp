// 学习目标：用函数模板复用比较规则，理解实例化后的类型。
// 动手实验：把字符串 zoo 改为 apple，对照整数和字符串各选了谁。
// 运行前预测：字符串的最大值按长度还是字典顺序？
// 验收：整数选 7，字符串选 zoo。

#include "lesson_trace.hpp"

#include <string>
template<class T> T larger(T a,T b){return a<b?b:a;}
int main(){
    lesson::step("两个实例化", {{"int",lesson::number(larger(3,7))},
        {"string",larger(std::string("zoo"),std::string("book"))}});
}
