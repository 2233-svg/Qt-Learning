#include "demo_support.hpp"
#include <array>
#include <cstddef>
#include <cstdint>
#include <limits>

extern "C" std::uint64_t arch_array_sum(const std::uint64_t* values, std::size_t count);
extern "C" void arch_array_add(std::uint64_t* values, std::size_t count, std::uint64_t delta);
int main()
{
    return lesson::run("12", "真实 x64 数组寻址", "基址+下标*8 访问 uint64_t 数组，并处理空范围", [] {
        std::cout << "原生实现与调用约定：" << ARCH_ABI_NAME << '\n';
        std::array<std::uint64_t, 4> values{{1, 2, 3, 4}};
        lesson::expect(arch_array_sum(values.data(), values.size()), std::uint64_t{10}, "汇编累加数组");
        arch_array_add(values.data(), values.size(), 10);
        for (const auto value : values) std::cout << "更新后的元素=" << value << '\n';
        lesson::require(values == std::array<std::uint64_t, 4>{{11, 12, 13, 14}}, "逐项更新错误");
        lesson::expect(arch_array_sum(values.data(), values.size()), std::uint64_t{50}, "更新后的和");
        lesson::expect(arch_array_sum(nullptr, 0), std::uint64_t{0}, "空范围不得解引用空指针");
        arch_array_add(nullptr, 0, 1);
        std::array<std::uint64_t, 2> edge{{std::numeric_limits<std::uint64_t>::max(), 1}};
        lesson::expect(arch_array_sum(edge.data(), edge.size()), std::uint64_t{0}, "无符号模 2^64 累加");
        std::cout << "count 必须不超过实际数组长度；汇编没有自动的 vector 边界检查。\n";
    });
}
