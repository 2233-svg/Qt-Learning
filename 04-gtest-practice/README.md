# GoogleTest 动手练习

工作台现有 **6 节引导**，按“预测 → 改一处 → 观察 → 独立做原题”推进。[课程设计与原题衔接](workbench/课程设计.md)列出每节目标和对应任务。

从仓库根目录运行 `.\tools\build.ps1 -Practice gtest -Configuration Debug` 构建本项目的可视化练习。Visual Studio 生成器默认将程序放在 `.build/numbered/practice-gtest/Debug/Debug/gtest_practice.exe`。

工作台提供四节可运行的引导课。从 `TEST` 与 `EXPECT_EQ` 开始，依次练习 `TEST_F` 的状态隔离、`TEST_P` 的边界输入、异常和浮点容差。结果区每个测试占一条，能直接查看失败用例、参数和断言差异。

四道原题可以在工作台里编辑独立副本，并用实际 GoogleTest 运行。`test_assertions.cpp` 保留已有的加法断言练习；Fixture、参数化、异常与跟踪三个文件保留逐步完成的任务说明。首次运行需要可用的 GoogleTest，或联网获取仓库固定的 GoogleTest 版本。

在「第一条单元测试」里，先运行两个用例，再把被测函数 `add` 的加号改成减号。保持预期值为 7，观察 `EXPECT_EQ` 怎样报告实际的 −1 和失败位置，最后改回加号。`lesson::step` 负责在工作台显示数据，断言由 GoogleTest 执行。

## 练习顺序

1. `tests/test_assertions.cpp`：基础 TEST、被测函数、常见断言、EXPECT 与 ASSERT。
2. `tests/test_fixture.cpp`：队列实现、TEST_F、SetUp/TearDown 和状态隔离。
3. `tests/test_parameterized.cpp`：闰年函数、TEST_P、参数夹具和多组输入。
4. `tests/test_trace_and_exceptions.cpp`：SCOPED_TRACE、范围断言、异常和浮点误差。

每个源文件顶部都列有学习目标、建议验收场景和完成标准。你需要自己补充头文件、实现被测功能、编写测试并选择断言。不要只修改预期值来让测试通过。

## 在 Visual Studio 中打开

1. 确认安装“使用 C++ 的桌面开发”及 CMake 工具。
2. 选择 **文件 → 打开 → 文件夹**，打开包含 `CMakeLists.txt` 的本项目文件夹。
3. 第一次配置需要联网从 GitHub 下载 GoogleTest；等 CMake 配置完成。
4. 在顶部选择 `gtest_learning_demos.exe` 构建运行，或打开 **测试 → 测试资源管理器**。

刚打开时还没有实际测试用例，因此测试运行器会显示 0 个测试；这是预期状态。你写好 `TEST`、`TEST_F` 或 `TEST_P` 后，重新构建/刷新测试发现，再运行自己编写的用例。

## 命令行构建和测试

在项目目录的 PowerShell 中运行：

```powershell
cmake -S . -B build
cmake --build build --config Debug
ctest --test-dir build -C Debug --output-on-failure
```

项目使用 CMake 的 FetchContent 下载 GoogleTest，首次配置需要网络连接。CMake 配置和编译环境已验证可用。
