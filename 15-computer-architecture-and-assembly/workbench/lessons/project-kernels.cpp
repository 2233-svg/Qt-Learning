#include "kernels.hpp"
#include "lesson_trace.hpp"

#include <array>
#include <limits>

int main()
{
    const std::array values{3ULL, 5ULL, 7ULL, 9ULL};
    unsigned long long reference = 0;
    std::vector<std::pair<double, double>> totals{{0, 0}};
    for (std::size_t index = 0; index < values.size(); ++index) {
        reference += values[index];
        const auto actual = arch_cpp_sum(values.data(), index + 1);
        lesson::step("给真实源码更多数组元素",
            {{"已读取元素", lesson::number(index + 1)}, {"实际累加值", lesson::number(actual)}});
        totals.emplace_back(double(index + 1), double(actual));
    }
    const auto result = arch_cpp_sum(values.data(), values.size());
    const auto scaled = arch_cpp_scale(result);
    lesson::projectCheck("kernel", result == reference && scaled == 123,
        "核对原项目的数组累加和标量变换",
        {{"数组和", std::to_string(result)}, {"结果", std::to_string(scaled)}});
    lesson::plot("调用原函数得到的各段前缀和", totals, {0, 4, 0, 28});
}
