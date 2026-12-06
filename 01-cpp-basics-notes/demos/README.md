# C++ 基础笔记 Demo 化项目

这里把原始 Day1–Day11 笔记、XMind 和两份补充 DOCX 中的 C++ 语言/标准库主题整理成 15 节能运行、能自检的 C++17 小课。每节都从笔记里的问题出发，再补上可移植、安全或现代 C++ 的写法。逐条对应、未转换成代码的工具说明及勘误见[覆盖矩阵](覆盖矩阵与查缺补漏.md)；原始资料保持原样。

从仓库根目录构建并运行：

```powershell
cmake -S '.\01-cpp-basics-notes\demos' -B '.\.build\numbered\basics\manual-release' -DCMAKE_BUILD_TYPE=Release
cmake --build '.\.build\numbered\basics\manual-release' --config Release
ctest --test-dir '.\.build\numbered\basics\manual-release' -C Release --output-on-failure
$exe = Get-ChildItem '.\.build\numbered\basics\manual-release' -Recurse -Filter cpp_notes_demo.exe | Select-Object -First 1 -ExpandProperty FullName
& $exe list
& $exe day01
& $exe all
```

也可以执行统一构建脚本：`.\tools\build.ps1 -Project basics`。每节内部含确定性检查，CTest 会分别运行 15 节。

## 课程与笔记对应

| 命令 | 演示主题 | 笔记来源 |
|---|---|---|
| day01 | 程序、命名空间、bool、字符串、结构体、流 | Day1、XMind |
| day02 | 函数、默认参数、重载、引用、指针 | Day2、Day3 |
| day03 | 类、封装、inline、头文件与实现 | Day3、Day4 |
| day04 | 构造函数、成员初始化、=default/=delete | Day4、Day5、Day11 |
| day05 | this、对象大小、拷贝/赋值与深拷贝 | Day5、Day7 |
| day06 | 析构、RAII、匿名对象、友元函数与类 | Day6 |
| day07 | 运算符重载、前置/后置 ++、static | Day6、Day7 |
| day08 | 单例模式及共享状态风险 | Day8 |
| day09 | 继承访问级别、多继承、菱形与虚继承 | Day8、Day9 |
| day10 | 虚函数、多态、重载/重写、final/override、抽象类与虚析构 | Day9、Day10 |
| day11 | const/mutable、异常、类型转换与 explicit | Day10、Day11 补充 |
| day12 | 函数/类模板、vector/list/deque、迭代器与 erase | Day11 |
| day13 | map/set/multimap/multiset、pair、适配器、find/sort/for_each、反向迭代器与 C++11 基础 | Day11 及补充 |
| day14 | new 失败处理、智能指针、循环引用 | new 错误处理 DOCX、Day11 |
| day15 | 红黑树性质和插入修复 | 红黑树 DOCX、关联容器补充 |

笔记中的移动语义和独立 Lambda 专题沿用现成的[移动语义 Demo](../../02-cpp-modern-features/cpp11/03_move_semantics/demo.cpp)与[Lambda Demo](../../02-cpp-modern-features/cpp11/05_lambda/demo.cpp)，逐题构建见现代 C++ 项目。算法和设计模式扩展分别链接到 `03-cpp-data-structures-and-algorithms`、`08-cpp-oop-and-solid`，不在基础示例中重复实现全部内容。

勘误、遗漏和逐条来源见 [覆盖矩阵与查缺补漏](覆盖矩阵与查缺补漏.md)。
