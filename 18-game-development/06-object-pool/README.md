# 06 · 对象池、失效引用与性能证据

先修：RAII、vector、引用失效；17 的性能测量。读 `main.cpp` → `../include/game/pool.hpp`。运行 `./18-game-development/tools/Practice.ps1 -Lesson 06 -Run`。

已有：一次分配固定槽位、空闲列表、容量耗尽返回空、句柄包含索引与代数，回收后旧句柄不能访问复用槽位。`get()` 返回的指针只供当次操作使用，不要跨回收保存；本池非线程安全，未处理 64 位代数回绕。槽位中的值在回收时不销毁，适用于简单对象；持有文件/纹理等资源时需定义显式释放策略。

性能实验为可选项，先构建 Release，然后运行脚本打印的 exe 加 `--benchmark`：

```powershell
.\18-game-development\tools\Practice.ps1 -Lesson 06 -Configuration Release
.\.build\numbered\game\Release\Release\game06_pool.exe --benchmark
```

这是 VS 多配置的默认路径，其他生成器按实际输出路径运行。两种实现分别执行相同的一百万次创建/更新/回收，并比较 checksum；不把计时快慢作为测试通过条件。测量包含循环开销，不是纯 allocator 基准，也没有承诺对象池一定更快。

自己完成：

1. 将 07 子弹换为句柄池，检测满池时的游戏行为；保留活跃列表，避免每帧扫描所有空槽。
2. 做 AoS / SoA 两种布局，用相同数量、更新次数、数值精度比较；保存正确性 checksum。
3. 预热后重复测量至少 10 轮，记录机器/编译器/优化级别、p50/p95，结合 profiler 找热点，再决定是否优化。

验收：空池、满池、重复回收、越界句柄、旧句柄拒绝；长期压力下槽位数和分配量不增长。性能报告不能只写“快了 N 倍”，也不能用 Debug 的数字推断发布版本表现。
