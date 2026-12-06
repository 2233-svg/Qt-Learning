# C++ 数据结构与算法练习

这套练习补上原目录里相对薄弱的基础算法训练。其他项目已经覆盖 C++11–23 语言特性、文件 I/O、并发、网络、测试框架和 Qt；本项目把常见数据结构和算法放到可运行的小程序里，每个主题有边界用例、复杂度说明和继续动手题。

## 构建与运行

需要 CMake 3.20+ 和 C++20 编译器（Visual Studio 2022、GCC 或 Clang）。PowerShell：

```powershell
cmake -S . -B build
cmake --build build --config Release
.\build\Release\dsa_practice.exe list
.\build\Release\dsa_practice.exe all
ctest --test-dir build -C Release --output-on-failure
```

单独运行主题：`dsa_practice array|sort|linear|tree|graph|dp`。单配置生成器（如 Ninja）会把程序放在 `build/dsa_practice.exe`。

## 学习路线

| 顺序 | 命令 | 主题 | 重点与复杂度 |
|---|---|---|---|
| 1 | `array` | 数组、线性/二分查找 | 有序前置条件、重复元素、半开区间；O(n)/O(log n) |
| 2 | `sort` | 归并排序 | 分治、稳定性、辅助空间；O(n log n)/O(n) |
| 3 | `linear` | 栈、环形队列 | LIFO/FIFO、满/空、队尾绕回；操作 O(1) |
| 4 | `tree` | 二叉搜索树 | 不变量、中序遍历、`unique_ptr` 所有权；平均 O(log n)，退化 O(n) |
| 5 | `graph` | 邻接表、BFS | visited 防环、无权最短路；O(V+E) |
| 6 | `dp` | LCS、0/1 背包 | 状态、转移、初始化、滚动数组；O(mn)/O(nW) |
| 7 | `hash` | 开放寻址哈希表 | 线性探测、扩容、负载因子、平均/最坏复杂度 |
| 8 | `heap_avl` | 最小堆、AVL 插入 | 堆序性质、旋转、树高平衡、O(log n) |
| 9 | `graph_advanced` | 拓扑排序、Dijkstra | 入度与环检测；非负权最短路 O((V+E)log V) |

## 建议亲手扩展

1. 查找：实现递归二分、返回所有重复位置、处理空向量和极端索引。
2. 排序：加入比较器和稳定记录类型；统计比较次数，与 `std::sort` 比较随机/有序/逆序输入。
3. 线性结构：给环形队列加 `front()`、异常/空状态接口，并支持移动不可默认构造的类型。
4. 树：实现删除（叶子、单子、双子三类），然后比较普通 BST 与 AVL/红黑树的复杂度。
5. 图：实现 DFS、连通分量、拓扑排序，再比较 Dijkstra 与 Bellman-Ford；明确负权边为何不适用。
6. 动态规划：恢复 LCS 字符串和背包选取方案；加入硬币兑换，并构造贪心失败的反例。
7. 用 GTest 重写断言，加入随机小输入与暴力参考解对拍；用 sanitizers 检查未定义行为。

## 当前边界

这是短小的教学实现，不是通用容器库：二叉搜索树不平衡且忽略重复键；图的输入假定顶点编号合法；动态规划未做超大输入溢出保护。请先读实现、跑边界用例，再完成扩展题。可将这里的算法测试接入旁边的 `04-gtest-practice`，而非把 `assert` 当成完整测试框架。
