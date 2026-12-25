# 现代 C++ 练习 Demo

桌面工作台提供 8 章、92 节可运行练习。用章节和小节下拉框选课，每节都有独立的源码和运行反馈。[工作台使用说明](workbench/README.md)

按原文章节编排，共 46 个特性，其中 44 个对应原文，另有线程与互斥锁、移动捕获两项补充。每个特性有一个可运行的短示例和一道独立练习。[知离叶《C++ 新特性总结：从 C++11 到 C++23》](https://www.cnblogs.com/zhiliye/p/19879062)

```text
cpp11/
  01_auto_decltype/
    article_demo.hpp 本题特性示例，含中文注释
    demo.cpp         可执行入口与练习验收的参考实现
    exercise.hpp    本题 TODO，自己在这里写
    check.hpp       本题输入和结果检查
  02_smart_pointers/
  03_move_semantics/
  ...
cpp14/
cpp17/
cpp20/
cpp23/
```

[全部题目索引](docs/feature_index.md) · [原文修正说明](docs/article_notes.md)

## 在 Visual Studio 中使用

双击 `02-cpp-modern-features.sln`，题目按 C++11 / 14 / 17 / 20 / 23 分组。
右键具体题目（例如 `cpp11_01_auto_decltype`）→ 设为启动项目 → Ctrl+F5。
项目默认运行演示；在“属性 → 调试 → 命令参数”中填 `--exercise` 则检查自己的实现。
根目录解决方案使用 VS2022/v143；MSVC 的 C++11 项目使用 C++14 编译模式，源码仅用 C++11 特性。
如果 VS 已打开修复前的解决方案，请先关闭它，再重新打开根目录的 `02-cpp-modern-features.sln`，让 IDE 重新读取项目分组。

## 练一道题

1. 打开 `cpp11/01_auto_decltype/article_demo.hpp`，看这一个特性的演示。
2. 在同目录 `exercise.hpp` 中完成 TODO，可在命名空间中添加辅助类或模板。
3. 重新构建这道题，带 `--exercise` 运行。
4. 需要查看验收输入时打开同目录 `check.hpp`。

```powershell
# 自动发现 Visual Studio，构建并检查全部普通题目
.\build_windows.ps1

# 只构建并运行当前题目
cmake --build build-practice --config Release --target cpp11_01_auto_decltype
.\build-practice\Release\cpp11_01_auto_decltype.exe
.\build-practice\Release\cpp11_01_auto_decltype.exe --exercise
```

直接运行是演示；`--exercise` 是自己的实现；`--check` 用于自动检查参考实现。
`PASS` 通过，`PENDING` 待完成，`FAIL` 结果错误，`SKIP` 工具链不支持；对应退出码 0、2、1、77。
检查验证行为，是否使用题目要求的语言特性仍需结合源码和 `static_assert` 阅读。

## 模块与其他构建方式

20.04 模块位于 `cpp20/04_modules/`，使用真实的 `.ixx` 接口文件：

```powershell
.\build_windows.ps1 -WithModules
.\build-practice\Release\cpp20_04_modules_demo.exe
```

见 [模块练习](cpp20/04_modules/README.md)。需要 CMake 3.28+ 和支持模块扫描的编译器、生成器。

其他平台使用 CMake 3.20+：

```bash
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build --target cpp20_02_ranges
./build/cpp20_02_ranges
```

构建全部后，可用 `ctest --test-dir build --output-on-failure` 检查。
C++23 不可用时配置 `-DBUILD_CPP23=OFF`，Windows 脚本对应 `-SkipCpp23`。
可选库特性会按能力跳过；编译器必须支持所构建题目的核心语言特性。
