// 学习目标：以字节偏移验证数组元素地址，不假定 int 一定四字节。
// 动手实验：把元素类型换成 double，对照相邻元素间距。
// 运行前预测：下标加一等于地址数值加一字节吗？
// 验收：每个偏移等于下标乘 sizeof(int)。

#include "lesson_trace.hpp"

#include <array>
#include <cstddef>
int main(){
    std::array<int,3> values{3,5,8};
    const auto* base=reinterpret_cast<const unsigned char*>(values.data());
    for(std::size_t index=0;index<values.size();++index){
        const auto* address=reinterpret_cast<const unsigned char*>(&values[index]);
        lesson::step("数组寻址",{{"下标",lesson::number(index)},{"字节偏移",lesson::number(address-base)},
            {"元素大小",lesson::number(sizeof(int))}});
    }
}
