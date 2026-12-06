# 05 · 先验证结果，再谈快慢

这一节看同一块行优先矩阵：按行遍历与按列遍历结果相同，但访问顺序不同。它适合观察缓存局部性，也适合练习怎样做可信的测量。

```powershell
.\17-qt-desktop-to-gpu\tools\Practice.ps1 -Lesson 05 -Test
.\17-qt-desktop-to-gpu\tools\Practice.ps1 -Lesson 05 -Configuration Release -Run
```

第一条用 Debug、小矩阵验证结果相同；第二条单独构建 Release，再运行 1024×1024 的测量。平时调试用 Debug，研究优化才用 Release，这两份 exe 互不更新。

输出包含相同的求和结果、N、7 次测量的中位数 row_us/column_us。每组先预热，计时用 steady_clock；volatile 结果槽只是让结果被使用，不提供线程同步。程序不把“按行必须快于按列”写成测试断言。

## 你来做

| 次序 | 任务 | 验收 |
|---|---|---|
| 1 | 将 N 改为受限命令行参数，并避免 n*n 溢出 | 0、负数、极大输入明确拒绝，正常矩阵两种结果相同 |
| 2 | 轮换测量顺序，输出每次样本 | 记录编译器/配置/N/7 个值，比较中位数和波动 |
| 3 | 添加分块遍历，比较不同 block 大小 | 同一数据与结果检查通过，再报告耗时，别只贴比值 |
| 4 | 用 VS CPU Profiler 或采样工具找热点 | 留下热点函数/占比与一次有依据的改动，复跑正确性 |

先不要在被计时循环里打印、分配整块数据或做磁盘 I/O。不同 CPU、缓存、优化器和后台负载都可能改变结果；Debug 的时间只用于排查，不用于性能结论。

理解访问顺序后去下一节看指令与 ABI。更多内容见[第 15 模块缓存实验](../../15-computer-architecture-and-assembly/README.md)。回到[总路线](../README.md)。
