# 调试、质量与性能实践

## 调试练习

在 `practice::checked_add` 设置断点，分别运行正常相加、正溢出、负溢出输入。观察条件断点、局部变量、调用栈和返回路径。Visual Studio 可在“调试 → 窗口”打开调用堆栈/局部变量；GDB/LLDB 可练 `break`、`run`、`next`、`step`、`bt`、`print`。遇到崩溃先看第一处无效访问的栈，不要只看最后一行异常退出。

## Sanitizer 与静态分析

- MSVC AddressSanitizer：配置 `-DPRACTICE_ENABLE_ASAN=ON` 后 Debug 构建运行测试。
- GCC/Clang ASan+UBSan：同一开关可查越界、use-after-free 和部分未定义行为。
- ThreadSanitizer：使用支持的 Clang/GCC 单独配置 `-fsanitize=thread -g -O1`；它与 ASan 不能放在同一次构建中。
- Clang-Tidy：`clang-tidy src/math.cpp -- -std=c++20 -Iinclude`；`.clang-tidy` 提供初始规则，按代码库逐步收紧。
- 覆盖率：GCC/Clang 用 `--coverage` 编译链接，运行 CTest 后用 `gcov`/`llvm-cov` 看未覆盖分支；覆盖率不能替代断言质量。

为观察工具效果，可以在本地 scratch 副本里临时加入越界读或未初始化使用，确认 sanitizer 报告后立即撤销；不要把故意缺陷合进正常练习分支。

## 性能对比

`algorithm_benchmark` 在相同确定性输入上比较 O(n²) 枚举相同数值对和排序后计数 O(n log n)，先验证答案一致再打印耗时。用 Release 构建运行多次；记录 CPU、编译器、输入规模和中位数。修改算法后先检查正确性，再测新版本。微基准会受频率调节、后台负载和缓存状态影响，单次结果不能证明优化。

用 Visual Studio Performance Profiler 的 CPU Usage 找热点，再用 Memory Usage 看分配；Linux 可用 `perf record/report` 或 Instruments（macOS）。区分采样剖析和基准计时：剖析器用于定位热点，独立基准用于量化改动。先测基线，优化一个热点，再重复同一 workload；报告 P50/P95 延迟或吞吐、CPU 与内存变化，说明性能和复杂度/内存之间的权衡。
