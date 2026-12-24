# 现代 C++ 场景训练台

这是一个 Qt Widgets 桌面训练项目。左侧用短示例讲解 46 个 C++11–C++23 特性，右侧用学习计划板场景练习。[示例来源与勘误](../docs/article_notes.md)

## 使用界面

上方按 C++ 标准筛选，右侧场景资源管理器可以搜索并切换题目。“特性示例”显示当前题目带中文注释的代码，“特性视图”把当前语法或库特性的关键对象关系画出来。需要查看练习的参考答案和输入数据时，可切换到“练习参考”及“计划数据结构”。

- **运行示例**会编译左侧的特性示例，并将实际输出显示在“示例运行”的结果表格里。
- **保存并运行我的代码**会把右侧内容保存到 exercises/，再独立编译并对照预期结果。
- “特性视图”会同步显示配置、编译、运行阶段，并在运行结束后呈现结果表中的实际输出。图示用于解释特性关系，实际结果以运行表格为准。
- **我的运行**显示练习检查状态及代码执行后的任务表。两种运行方式都可通过“编译日志”查看 CMake 输出。
- 编译使用对应题目的 C++ 标准。模块题使用独立模块接口构建。
- “我已掌握”状态保存在用户应用数据目录。
- 练习编辑器支持当前源码和常用 `std::` 名称补全。用 **Ctrl+空格** 打开候选。

右侧练习保存为 exercises/11_01.cpp、exercises/20_04.ixx 这类文件。运行时生成的临时工程位于用户应用数据目录的 runner/ 子目录，不会改写课程原有的 cpp11/、cpp17/ 示例与练习。

## 特性示例

- C++11 对比 Lambda 的空捕获、值捕获和引用捕获。
- C++17 用 visit 读取 variant 中的整数、浮点数和字符串，或用 apply 展开 tuple 调用函数。
- C++20 用 Ranges 筛选奇数、翻倍并排序，或用协程生成斐波那契数列。
- C++23 用 expected 返回除法结果或错误，用 mdspan 读取二维矩阵。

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
