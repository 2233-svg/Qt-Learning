#include "demo_support.hpp"
#include "kernels.hpp"
#include <limits>

int main()
{
    return lesson::run("14", "从 C++ 到汇编清单", "同一份函数同时生成未优化和优化清单，先验证语义再读指令", [] {
        lesson::expect(arch_cpp_scale(7), 38ull, "7*5+3");
        const unsigned long long values[]{10, 20, 30};
        lesson::expect(arch_cpp_sum(values, 3), 60ull, "C++ 数组求和");
        lesson::expect(arch_cpp_sum(nullptr, 0), 0ull, "空范围");
        const auto maximum = std::numeric_limits<unsigned long long>::max();
        lesson::expect(arch_cpp_scale(maximum), maximum - 1, "无符号算术回绕");
        std::cout << "构建目录 listing/<配置>/ 中有 kernels-debug 和 kernels-optimized 清单。\n"
                     "对照 arch_cpp_scale、arch_cpp_sum 标签；优化后变量可能不再对应独立内存位置。\n";
    });
}
