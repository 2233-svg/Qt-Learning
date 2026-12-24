# C++ 基础：短例子 + 练习 TODO

从仓库根目录运行 `.\tools\build.ps1 -Practice basics -Configuration Debug` 构建本项目的可视化练习。Visual Studio 生成器默认将程序放在 `.build/numbered/practice-basics/Debug/Debug/basics_practice.exe`。

这一组从变量、结构体字段和值的变化入手，再进入原有 15 节 Demo。Demo 的实际输出可以逐条观察。

每节只用小变量、小类型展示知识点；关键输出旁写了预期结果。先读代码预测输出，再运行，最后完成附近的 TODO。共 15 节，原始笔记不变。

- 每个 dayXX 文件都能单独编译运行，只依赖 C++17 标准库。
- 直接从文件里的 dayXX() 开始读，底部 main() 只是调用它。
- 每段编号注释对应一个知识点；错误用法保持注释，练习时一次只取消一处，观察后恢复。
- TODO 不附答案，可以在注释下添加自己的代码。
- 匿名 namespace 只用来避免不同课的同名类型冲突，不影响本节代码的使用。
- 红黑树先看三个节点的右旋、变色；其余情况留作练习。

## 构建和运行

在仓库根目录的 PowerShell 中执行：

~~~powershell
cmake -S .\01-cpp-basics-notes\demos -B .\.build\numbered\basics\Release
cmake --build .\.build\numbered\basics\Release --config Release
.\.build\numbered\basics\Release\Release\day01.exe
~~~

以上 exe 路径适用于 Visual Studio 生成器。每节有自己的目标，例如只构建第 5 节：

~~~powershell
cmake --build .\.build\numbered\basics\Release --config Release --target day05
.\.build\numbered\basics\Release\Release\day05.exe
~~~

也可以继续使用统一入口：

~~~powershell
.\.build\numbered\basics\Release\Release\cpp_notes_demo.exe list
.\.build\numbered\basics\Release\Release\cpp_notes_demo.exe day05
.\.build\numbered\basics\Release\Release\cpp_notes_demo.exe all
ctest --test-dir .\.build\numbered\basics\Release -C Release --output-on-failure
~~~

CTest 的 30 项是独立入口和统一入口的运行检查；知识点的预期输出直接写在源代码中，方便练习时对照。也支持仓库统一脚本：.\tools\build.ps1 -Project basics。

有 g++ 时，可以完全绕过项目，单独编译一节：

~~~powershell
g++ -std=c++17 .\01-cpp-basics-notes\demos\src\day01_foundations.cpp -o day01.exe
.\day01.exe
~~~

## 选课

| 文件 | 直接观察什么 | 练习示例 |
|---|---|---|
| [day01](src/day01_foundations.cpp) | bool、string、struct、命名空间、输入流 | 去掉 ignore，观察空行 |
| [day02](src/day02_functions_references.cpp) | 默认参数、重载、传值/引用、指针、new/delete | 写引用交换函数 |
| [day03](src/day03_classes.cpp) | public/private、封装、类外定义、inline | 添加及格判断 |
| [day04](src/day04_construction.cpp) | 默认/有参/拷贝构造、初始化列表、default/delete | 打印构造调用 |
| [day05](src/day05_copy_and_layout.cpp) | this、指针浅拷贝、单个 int 深拷贝、赋值、sizeof | 检查副本地址 |
| [day06](src/day06_lifetime_and_friends.cpp) | 构造/析构顺序、临时对象、友元函数和类 | 预测析构顺序 |
| [day07](src/day07_operators_and_static.cpp) | +、前/后置 ++、流运算符、static | 实现减法 |
| [day08](src/day08_singleton.cpp) | 两次取到同一个对象、共享状态 | 通过第二个引用修改值 |
| [day09](src/day09_inheritance.cpp) | 继承权限、两份基类、虚继承的一份基类 | 移除 virtual 比较 |
| [day10](src/day10_polymorphism.cpp) | 基类指针调用不同实现、纯虚函数、虚析构 | 添加 Cow |
| [day11](src/day11_const_exceptions_casts.cpp) | const/mutable、explicit、转换、throw/catch | 观察转换失败 |
| [day12](src/day12_templates_and_sequences.cpp) | 模板、vector/list/deque、迭代器删除 | 改成删除奇数 |
| [day13](src/day13_associative_and_adapters.cpp) | map/set、适配器、排序查找、lambda、array | 逐个弹出优先队列元素 |
| [day14](src/day14_allocation_and_smart_pointers.cpp) | new 失败分支、独占/共享所有权、weak_ptr | 观察对象销毁后的 lock |
| [day15](src/day15_red_black_tree.cpp) | 三个节点的右旋和变色 | 写对称的左旋 |

来源、精简范围与勘误见 [覆盖矩阵与查缺补漏](覆盖矩阵与查缺补漏.md)。移动语义和 Lambda 的深入示例分别见 [移动语义](../../02-cpp-modern-features/cpp11/03_move_semantics/demo.cpp) 和 [Lambda](../../02-cpp-modern-features/cpp11/05_lambda/demo.cpp)。
