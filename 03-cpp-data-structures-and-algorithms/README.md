# C++ 数据结构与算法练习

可视化工作台按 9 章、49 节组织，从创建节点、单次比较与连边，逐步进入完整算法。最后一章把图、优先队列和路径回溯接成路线规划，右侧画出封路前后的实际路线。 [全部工作台的课程衔接总览](../docs/工作台课程衔接总览.md)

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

### 可视化练习工作台

从仓库根目录运行 `.\tools\build.ps1 -Project algorithms -Configuration Debug`，然后打开 `.build/numbered/algorithms/Debug/Debug/dsa_workbench.exe`（Visual Studio 生成器）。如果脚本为生成器分配了另一个构建目录，以它输出的目录为准。

工作台默认打开「树与二叉搜索树」第一节。左侧编辑当前小节的代码，右侧始终显示结构图。用 **Ctrl+Enter** 编译并运行，之后可以单步、播放或拖动时间线。「⋯」提供跳到指定步骤、播放速度及运行日志。点「定位代码」可回到当前快照对应的源码。

树和链表的节点卡片显示实际运行地址。箭头由当前帧的 `left`、`right` 或 `next` 决定，悬停在节点卡片上可以查看各字段保存的地址。试着在第二节删除一条孩子指针赋值，或在链表回边一节改动尾节点的 `next`。不同次运行的地址可能变化，适合在同一次运行的相邻帧间比较。

带 `@NODE_VALUE@` 的小节会显示输入框，运行时将它替换为输入值。代码位于 `workbench/exercises`，草稿沿用已有练习编号。较早的索引树草稿仍可运行，要体验指针版可以点「恢复起始代码」。

| 工作台主题 | 画布展示 |
|---|---|
| 数组线性查找、二分查找、重复范围与整数边界 | 当前检查元素、半开区间、重复项位置 |
| 插入排序、归并排序、稳定记录排序与比较统计 | 数组/记录顺序、比较位置、比较次数与稳定性 |
| 栈、环形队列、队列接口与异常 | 栈顶、队头、队尾、槽位、满/空状态 |
| 单链表的节点与 next 指针 | 头指针、节点地址、空指针与真实回边 |
| BST 插入/查找/删除、AVL 插入和高度对比 | 左右孩子指针、节点地址、搜索路径和旋转前后连接 |
| BFS、DFS 连通分量、拓扑排序、Dijkstra、Bellman–Ford | 图结构、访问/入度/距离状态、队列、调用栈与路径 |
| LCS 长度和序列恢复、0/1 背包和方案恢复、硬币找零 | 动态规划表格、回溯格子、选中物品与贪心反例 |
| 开放寻址哈希表、最小堆 | 哈希槽位/冲突探测、堆层级和上浮下沉 |
| 随机小输入与参考结果对拍 | 每个固定种子用例的输入、排序结果和通过步骤 |

编辑时输入 `trace::`、`std::`、`.` 或 `->` 可触发相应的补全，输入普通标识符也会出现匹配项。按 **Ctrl+空格** 主动打开补全，用方向键选择，按 **Tab** 或 **Enter** 插入，按 **Esc** 关闭。补全依据当前练习的源码和内置接口，复杂的跨文件类型解析仍由编译工具负责。

## 命令行练习路线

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

## 已加入工作台的扩展练习

扩展练习代码与主路线一起显示在选择器中。新增内容涵盖重复值二分、稳定记录排序、环形队列的 `front()` 和异常、不可默认构造的 move-only 类型、BST 叶子/单子/双子删除、BST/AVL 高度对比、DFS 连通分量、Bellman–Ford 负边、LCS/背包方案恢复、硬币找零贪心反例以及确定性随机对拍。

### GoogleTest 与 sanitizers

从仓库根目录运行以下命令可配置 GoogleTest 属性测试并启用 MSVC AddressSanitizer，其他 MSVC 项目不受影响：

```powershell
.\tools\build.ps1 -Project algorithms -Configuration Debug -IncludeGTest -EnableSanitizers
```

GoogleTest 首次构建通过 CMake FetchContent 获取 v1.14.0，需可访问 GitHub。属性测试覆盖空输入、整数极值、重复值、固定种子的随机查找和排序对拍，以及相同键记录的稳定顺序。GCC/Clang 构建会同时启用 AddressSanitizer 与 UndefinedBehaviorSanitizer。若只要 sanitizers，可省略 `-IncludeGTest`；若只要 GoogleTest，可省略 `-EnableSanitizers`。

## 当前边界

这些实现用于学习和小规模可视化。原有命令行练习的图输入仍假定顶点编号合法，动态规划也没有针对超大输入做溢出保护。工作台里的独立示例使用有限规模的输入；随机对拍固定种子，便于复现。
