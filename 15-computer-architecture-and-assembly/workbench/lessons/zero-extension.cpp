// 学习目标：用明确的整数转换预测 x64 写 32 位寄存器的行为，再去原汇编验证。
// 动手实验：将 low 改成 0x80000000u，对照无符号扩展。
// 运行前预测：零扩展和保留高 32 位是一样的吗？
// 验收：模型结果为 4294967295；原课通过真实指令验证。

#include "lesson_trace.hpp"

#include <cstdint>
int main(){
    const std::uint32_t low=0xffffffffu;
    const std::uint64_t extended=low;
    lesson::step("零扩展预测",{{"低 32 位",std::to_string(low)},{"扩展为 64 位",std::to_string(extended)}});
}
