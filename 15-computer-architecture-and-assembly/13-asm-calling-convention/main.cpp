#include "demo_support.hpp"
#include <cstdint>

extern "C" std::uint64_t arch_call_cpp(std::uint64_t a, std::uint64_t b);
extern "C" std::uint64_t arch_sum_five(std::uint64_t a, std::uint64_t b, std::uint64_t c,
                                      std::uint64_t d, std::uint64_t e);
extern "C" std::uint64_t arch_cpp_mix(std::uint64_t a, std::uint64_t b)
{
    return a * 3 + b;
}
int main()
{
    return lesson::run("13", "C++ / 汇编互调与调用约定", "跟踪 C++ -> 汇编 -> C++ 的 CALL/RET 和第五个参数", [] {
        std::cout << "原生实现与调用约定：" << ARCH_ABI_NAME << '\n';
        lesson::expect(arch_call_cpp(4, 5), std::uint64_t{18}, "回调 (4*3+5) 后汇编再加 1");
        lesson::expect(arch_call_cpp(0, 0), std::uint64_t{1}, "零输入回调");
        lesson::expect(arch_sum_five(1, 2, 3, 4, 5), std::uint64_t{15}, "跨五个参数求和");
        std::cout << "Windows x64 前四个整数参数用 RCX/RDX/R8/R9，第五个在入口 [RSP+40]。\n"
                     "Linux System V 前六个整数参数用 RDI/RSI/RDX/RCX/R8/R9；不能直接互换实现。\n";
    });
}
