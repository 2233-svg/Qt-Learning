# Qt-Learning · C++ / Qt 学习与练习合集

包含 C++ 基础笔记、现代语言特性、算法、文件 I/O、并发、网络、测试、SOLID、工程化、安全与 Qt 项目。源码、笔记图片/PDF、题目和测试素材均在仓库中；编译器和 Qt 等开发环境需要在每台电脑上安装。

**新电脑先读[配置与迁移说明](docs/新电脑配置与迁移说明.md)**，逐项了解环境依赖、需要改的路径、可选依赖和未实现的练习。

## 获取与快速验证

```powershell
git clone --branch codex/portable-learning-2026-12-04 https://github.com/2233-svg/Qt-Learning.git
cd Qt-Learning
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\build.ps1
```

需要安装 Visual Studio C++ 工作负载、Windows SDK 和 CMake。脚本从自身位置定位源码，在 `.build/<项目>/<配置>` 重建；不依赖旧电脑路径。ExecutionPolicy Bypass 只用于此 PowerShell 进程，不修改机器策略。如组织策略不允许脚本，可逐项目运行 CMake 命令。

```powershell
# 指定几个项目，或切 Debug
.\tools\build.ps1 -Project algorithms,tasks -Configuration Debug
# 可选：GTest 首次配置需要网络
.\tools\build.ps1 -Project gtest
# 可选：把路径改成新电脑实际 Qt kit（MSVC x64）
.\tools\build.ps1 -Project qt -QtPrefix 'D:/Qt/6.11.1/msvc2022_64'
```

`-Project` 可接收多个逗号分隔的 key：`algorithms`、`solid`、`engineering`、`security`、`tasks`、`concurrency`、`networking`、`modern`、`io`、`gtest`、`qt`。默认跳过需要额外环境的 GTest 和 Qt；构建摘要及每个项目状态写入 `.build/verification-report.json`。VS 多配置生成器会把程序放在各自构建目录下的 `Release/` 或 `Debug/` 子目录。

Linux/macOS 可按子项目 README 用 CMake 构建；部分题目仅适用于 Windows。跨平台边界和首次迁移的路径设置见[配置与迁移说明](docs/新电脑配置与迁移说明.md)。

默认构建不等于所有练习已完成：I/O 题目大多只有题目说明；GoogleTest 初始没有实际用例；线程和网络还需手动运行；可选 Qt/TLS/Fuzzer 需要相应工具链。

## 内容索引

| 内容 | 入口 |
|---|---|
| 基础笔记、图片与 PDF | [c++笔记全部 基础](c++笔记全部%20基础/) |
| 必备知识体系 | [C++必备知识点与掌握清单](C++必备知识点与掌握清单.md) |
| 工具与软件使用 | [C++学习工具与软件使用指南](C++学习工具与软件使用指南.md) |
| 缺口盘点与路线 | [学习内容缺口与建议路线](学习内容缺口与建议路线.md) |
| 现代 C++11–23 | [cpp-modern-features](cpp-modern-features/README.md) |
| 数据结构与算法 | [C++数据结构与算法练习](C++数据结构与算法练习/README.md) |
| 文件 I/O | [C++文件IO分级练习](C++文件IO分级练习/README.md) |
| 并发与进程 | [C++线程进程练习demo](C++线程进程练习demo/README.md) |
| 网络 | [cpp-networking-practice](cpp-networking-practice/README.md) |
| GoogleTest | [GTest学习与练习](GTest学习与练习/README.md) |
| SOLID 与对象设计 | [C++面向对象设计与SOLID练习](C++面向对象设计与SOLID练习/README.md) |
| CMake/依赖/性能 | [C++工程化与依赖管理练习](C++工程化与依赖管理练习/README.md) |
| 安全与健壮性 | [C++安全与健壮性练习](C++安全与健壮性练习/README.md) |
| 完整 CLI 项目 | [C++任务管理器综合项目](C++任务管理器综合项目/README.md) |
| Qt6 | [Qt-C++从入门到精通](Qt-C++从入门到精通/README.md) |
| 验证边界 | [验证记录](docs/验证记录.md) |
| 维护规则 | [CONTRIBUTING.md](CONTRIBUTING.md) |
| 新电脑环境 | [配置与迁移说明](docs/新电脑配置与迁移说明.md) |

## 建议学习顺序

1. 先读基础笔记和[必备知识点清单](C++必备知识点与掌握清单.md)，选一个现代 C++ 特性练习熟悉工程结构。
2. 完成[数据结构与算法](C++数据结构与算法练习/README.md)，再用 [GoogleTest 练习](GTest学习与练习/README.md)学习测试方法。
3. 继续做[文件 I/O](C++文件IO分级练习/README.md)、[并发](C++线程进程练习demo/README.md)和[网络](cpp-networking-practice/README.md)，理解错误、边界和资源管理。
4. 最后用[SOLID](C++面向对象设计与SOLID练习/README.md)、[工程化](C++工程化与依赖管理练习/README.md)、[安全](C++安全与健壮性练习/README.md)和[任务管理器综合项目](C++任务管理器综合项目/README.md)整合能力；需要 GUI 时再进入 Qt 路线。

根目录没有单一 CMakeLists；每个练习是独立项目。选项目子目录打开 CMakeLists，或使用统一 PowerShell 脚本。脚本通过只读/临时测试验证已注册的自动化检查；网络交互、Qt GUI 和尚未实现的题目仍要按各自 README 手工完成。构建通过不代表练习已掌握。
