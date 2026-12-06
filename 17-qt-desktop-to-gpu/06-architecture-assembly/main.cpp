#include "course.hpp"
#include <array>
#include <cstdint>
#include <cstring>
#if defined(_MSC_VER) && (defined(_M_X64) || defined(_M_IX86))
#include <intrin.h>
#elif defined(__x86_64__) || defined(__i386__)
#include <cpuid.h>
#endif
#ifdef COURSE_NATIVE_ASM
extern "C" std::uint64_t course_popcount(std::uint64_t value);
#endif
unsigned reference_count(std::uint64_t value)
{
    unsigned count = 0;
    while (value) { value &= value - 1; ++count; }
    return count;
}
int main()
{
    return course::run("[06] CPU 特性与汇编：区分机器能力和程序实际使用的指令", [] {
        std::array<unsigned, 4> registers{};
#if defined(_MSC_VER) && (defined(_M_X64) || defined(_M_IX86))
        int values[4]{}; __cpuid(values, 0);
        for (unsigned i = 0; i != 4; ++i) registers[i] = static_cast<unsigned>(values[i]);
#elif defined(__x86_64__) || defined(__i386__)
        __get_cpuid(0, &registers[0], &registers[1], &registers[2], &registers[3]);
#endif
        if (registers[0]) {
            char vendor[13]{};
            std::memcpy(vendor, &registers[1], 4); std::memcpy(vendor + 4, &registers[3], 4);
            std::memcpy(vendor + 8, &registers[2], 4);
            std::cout << "CPUID vendor=" << vendor << '\n';
        } else std::cout << "本平台没有启用 x86 CPUID 查询。\n";
        for (const std::uint64_t value : {0ull, 1ull, 0xFFull, 0x8000000000000000ull, ~0ull}) {
            const auto expected = reference_count(value);
#ifdef COURSE_NATIVE_ASM
            course::expect(course_popcount(value), static_cast<std::uint64_t>(expected), "真实汇编位计数");
#else
            std::cout << "C++ 位计数=" << expected << "；本配置没有原生汇编目标。\n";
#endif
        }
        std::cout << "汇编使用逐位消除循环，不要求 POPCNT 指令；后续用第 15 模块观察 ABI/反汇编。\n";
    });
}
