# GoogleTest 动手练习

工作台提供 **5 章 13 节**。用顶部的章节和小节下拉框选课，左侧一次编辑一节代码，切换时保存草稿。[课程目录](workbench/课程设计.md)

从仓库根目录运行 `.\tools\build.ps1 -Practice gtest -Configuration Debug`。Visual Studio 生成器默认输出 `.build/numbered/practice-gtest/Debug/Debug/gtest_practice.exe`。

用 **Ctrl+Enter** 运行。右侧从 GoogleTest 的 XML 报告读取结果，每项测试显示为一张卡片。展开卡片可看参数、观测顺序、断言诊断或跳过原因，并定位对应代码。同一节重新运行会标出状态和观测值的变化。完整日志放在「⋯」里。

在「用 EXPECT_EQ 比较实际值」中，先运行，再把 `add` 的加号改成减号。保持预期值为 7，查看失败卡中的实际值 −1 和断言位置。

首次运行需要可用的 GoogleTest 1.14.0，或联网获取固定版本。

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
