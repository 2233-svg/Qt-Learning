#include "demo_support.hpp"
#include <cstdint>
#include <limits>

extern "C" std::uint64_t arch_register_mix(std::uint64_t a, std::uint64_t b);
extern "C" std::uint64_t arch_zero_extend32(std::uint64_t value);
int main()
{
    return lesson::run("10", "真实 x64 寄存器", "调用独立汇编源文件，观察 64 位算术和写 EAX 的零扩展", [] {
        std::cout << "原生实现与调用约定：" << ARCH_ABI_NAME << '\n';
        lesson::expect(arch_register_mix(42, 10), (std::uint64_t{42} + 10) ^ 0x55u, "(42+10) XOR 0x55");
        lesson::expect(arch_register_mix(std::numeric_limits<std::uint64_t>::max(), 1), std::uint64_t{0x55},
                       "64 位加法回绕后 XOR");
        lesson::expect(arch_zero_extend32(0xFFFFFFFF12345678ull), std::uint64_t{0x12345678},
                       "写入 EAX 后 RAX 高 32 位清零");
        std::cout << "MOV 复制位模式；LEA 在这里计算 a+b，不读取方括号内的内存。\n";
    });
}
