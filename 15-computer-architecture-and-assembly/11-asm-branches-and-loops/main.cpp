#include "demo_support.hpp"
#include <cstdint>
#include <limits>

extern "C" std::uint64_t arch_sum_to_n(std::uint64_t n);
extern "C" std::int64_t arch_signed_max(std::int64_t a, std::int64_t b);
extern "C" std::uint64_t arch_unsigned_max(std::uint64_t a, std::uint64_t b);
int main()
{
    return lesson::run("11", "真实 x64 循环与比较", "CMP 后 JGE 与 JAE 对同一位模式作出不同解释", [] {
        std::cout << "原生实现与调用约定：" << ARCH_ABI_NAME << '\n';
        for (const std::uint64_t n : {0u, 1u, 5u, 100u})
            lesson::expect(arch_sum_to_n(n), n * (n + 1) / 2, "循环累加 1..n");
        lesson::expect(arch_signed_max(-1, 1), std::int64_t{1}, "带符号比较 -1 和 1");
        const auto maximum = std::numeric_limits<std::uint64_t>::max();
        lesson::expect(arch_unsigned_max(maximum, 1), maximum, "无符号比较全 1 位模式和 1");
        lesson::expect(arch_signed_max(std::numeric_limits<std::int64_t>::min(),
                                      std::numeric_limits<std::int64_t>::max()),
                       std::numeric_limits<std::int64_t>::max(), "带符号极值比较");
        std::cout << "CMP 设置标志但不保存差值；JGE 看 SF==OF，JAE 看 CF==0。\n";
    });
}
