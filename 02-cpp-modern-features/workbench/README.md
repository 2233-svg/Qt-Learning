# 现代 C++ 场景训练台

这是一个 Qt Widgets 桌面训练项目，把 46 个 C++11–C++23 特性放进同一个真实使用场景——学习计划板。每道练习都围绕任务标题、分类、预估分钟、优先级和完成状态展开。

## 使用界面

上方按 C++ 标准筛选 46 道场景。左侧显示当前题的完整实现，旁边的“计划数据结构”标签页显示共享的 StudyTask、Planner 和默认任务数据。右侧可以直接编辑自己的实现。

- **运行左侧实现**会编译参考代码。
- **保存并运行我的代码**会把右侧内容保存到 exercises/，再独立编译并对照预期结果。
- 结果区显示通过状态、运行日志，以及代码执行后的任务表。
- 编译使用对应题目的 C++ 标准。模块题使用独立模块接口构建。
- “我已掌握”状态保存在用户应用数据目录。

右侧练习保存为 exercises/11_01.cpp、exercises/20_04.ixx 这类文件。运行时生成的临时工程位于用户应用数据目录的 runner/ 子目录，不会改写课程原有的 cpp11/、cpp17/ 示例与练习。

## 场景示例

- C++11 范围 for 为未完成任务增加预计时间，Lambda 找出最高优先级的未完成任务。
- C++17 optional 按编号查找任务，variant 处理任务提醒，filesystem 组合导出路径。
- C++20 Concepts 约束分钟类型，Ranges 筛选未完成任务，span 修改每日计划的一段数据，协程生成提醒编号。
- C++23 expected 校验新增任务，显式对象参数计算任务耗时，mdspan 读取每周计划矩阵。

## 构建和启动

需要 Qt 6.5 或更高版本，以及支持本项目特性的 C++23 编译器。Windows 使用与 MSVC 匹配的 Qt Kit。

在仓库根目录的 PowerShell 中运行：

~~~powershell
cmake -S .\02-cpp-modern-features\workbench -B .\.build\numbered\modern\workbench -G "Visual Studio 18 2026" -A x64 -DCMAKE_PREFIX_PATH="C:\Qt\6.11.1\msvc2022_64"
cmake --build .\.build\numbered\modern\workbench --config Debug
.\.build\numbered\modern\workbench\Debug\modern_cpp_workbench.exe
~~~

Windows 构建会运行 windeployqt，将 Qt 运行库和平台插件放到 exe 旁边。Debug 版本的 Qt DLL 文件名带有 `d` 后缀，例如 `Qt6Guid.dll`，Release 版本则是 `Qt6Gui.dll`。

## 验证

全部 46 道参考实现已用 MSVC 19.51 构建并运行检查，含 C++20 Modules 与 C++23 特性。界面内也验证了参考实现、右侧代码编辑保存、通过/未通过结果和 Modules 动态编译流程。
