# Qt-Learning · C++ / Qt 学习与练习合集

[逐课课程设计与原题衔接](docs/工作台课程衔接总览.md)汇总各工作台的章节、动手实验和综合验收入口。

包含 C++ 基础笔记、现代语言特性、算法、文件 I/O、并发、网络、测试、SOLID、工程化、安全与 Qt 项目。源码、笔记图片/PDF、题目和测试素材均在仓库中；编译器和 Qt 等开发环境需要在每台电脑上安装。

**新电脑先读[配置与迁移说明](docs/新电脑配置与迁移说明.md)**，逐项了解环境依赖、需要改的路径、可选依赖和未实现的练习。

顶层课程目录统一采用 `序号-小写英文-短横线`，编号和学习顺序保持一致。中文资料继续保留；旧目录与新目录的对应关系见[目录命名对照](docs/目录命名对照.md)。

## 各项目的可视化练习

从当前项目的 README 进入自己的工作台。可以在 IDE 中打开该项目的 `workbench/CMakeLists.txt`，也可以在仓库根目录执行 `.\tools\build.ps1 -Practice io -Configuration Debug` 构建文件 I/O 工作台。其他项目标识见[课程目录](tools/learning-workbench/catalog.json)。

00–18 所有编号目录均有入口，14 下包含前沿实战 01–03。价格监控目录未更改或加入这份课表与验证。现代 C++ 和数据结构/算法保留原工作台，其余 19 个项目各有独立课表及 CMake 入口。

不同练习观察不同结果。Git 看状态变化，I/O 核对文件内容和流状态，Qt 用离屏控件预览观察信号带来的变化，遥测用折线看连续采样，算法继续使用原有节点和结构画布。新增工作台把个人代码和运行产物分别保存在应用数据与临时运行目录。现代 C++ 和数据结构继续使用各自的原生工作台。价格监控沿用自己的项目入口。

新增工作台各自记住上次停留的课，可以从一个短实验开始，也可以直接跳到已有基础的进阶题。原生汇编、真实 GPU 窗口、Unreal 工程及交互式双端网络练习的要求各不相同，运行方法见各自项目说明。

在引导课里，可以先回答「运行前想一想」，运行起始代码，再只改一处来验证预测。「查看预期结果」用于最后对照。点击生成的观测步骤后，可用「定位代码」找到发出它的那一行。

各项目的结果区按内容组织。GoogleTest 逐用例报告断言和参数，文件 I/O 显示生成文件，Qt 显示控件变化，游戏课画位置与位移，任务管理课可对照状态变化。需要 MASM/GAS、GPU 窗口或 Unreal 的课程在原工程里运行。

## 从零实战：Qt Learning Studio

按文件名前的序号学习：先看 [00 课程地图](13-qt-learning-studio/docs/00-课程地图与覆盖清单.md)，再从 [01 环境与空窗口](13-qt-learning-studio/docs/01-环境与空窗口.md) 开始。课程用 **Qt 6 Widgets / C++17** 搭建大模型客户端风格的工作台，之后依次增加布局、信号槽、Model/View、会话、文件 I/O、现代 C++、网络、并发、SQLite、测试、安全和部署。

- [项目说明与构建方法](13-qt-learning-studio/README.md)
- [00 课程地图与内容覆盖清单](13-qt-learning-studio/docs/00-课程地图与覆盖清单.md)
- [CMake 工程入口](13-qt-learning-studio/CMakeLists.txt) · [程序入口](13-qt-learning-studio/src/main.cpp) · [窗口实现](13-qt-learning-studio/src/mainwindow.cpp)

当前代码从**第 01 课起步**：离线界面原型包含消息发送/清空、课程文件树、文件名过滤和系统默认程序打开资料。工作台不复制或写入课程源文件；双击时由系统打开原件。尚未接入真实大模型，也尚未完成后续章节功能。

覆盖清单把本仓库的全部学习模块对应到后续功能与练习，包括基础笔记、C++11–23、算法、24 道文件 I/O 题、并发、网络、SOLID、任务管理器、GoogleTest、安全、工程化以及 Qt Widgets/Quick。图片、PDF、DOCX、XMind、源码和测试素材可从资料树访问；不同 C++ 标准或平台专属练习继续按独立工程构建和验收。

在 Qt Creator 打开 `13-qt-learning-studio/CMakeLists.txt`，选择 ABI 匹配的 Desktop Kit，运行后选择本仓库根目录作为课程资料目录。该工作台可在 Qt Creator 中单独构建；Windows + Qt 6.11.1 MinGW / GCC 13.1 已完成构建、命令行版本检查和无界面启动检查；交互与部署验证范围见[验证记录](docs/验证记录.md)。

## 获取与快速验证

仓库文本文件和 C++ 窄字符串按 UTF-8 编码；Windows 命令行示例会在启动时将控制台输入和输出代码页设为 UTF-8。新增控制台 target 请复用 `common/Utf8.cmake` 与 `common/console_utf8.hpp`。旧二进制或未采用初始化的新程序，可在运行前执行 `chcp 65001`。

```powershell
git clone --branch codex/portable-learning-2026-12-04 https://github.com/2233-svg/Qt-Learning.git
cd Qt-Learning
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\build.ps1
```

Windows 统一构建需要安装 Visual Studio C++ 工作负载、Windows SDK、CMake 3.24+ 和 Qt 部署工具。价格监控还需要同一 Qt Kit 的 WebEngine、WebChannel 和 Positioning 组件。Qt 路径集中保存在 [`tools/qt-toolchain.json`](tools/qt-toolchain.json) 的 `qtPrefix`。换电脑时只需把它改为对应 Qt Kit 根目录，例如 `D:/Qt/6.11.1/msvc2022_64`。统一脚本会检测本机 Visual Studio 和 CMake 支持的生成器，并为不同项目使用隔离构建目录。每个 Qt CMake 入口也会读取这份配置，所以命令行和 Qt Creator 共用同一个 Qt Kit 路径。脚本还会把 Qt DLL 和平台插件部署到程序旁边，生成物位于 `.build/numbered/<项目>/<配置>`。

```powershell
# 指定几个项目，或切 Debug
.\tools\build.ps1 -Project algorithms,tasks -Configuration Debug
# 可选：GTest 首次配置需要网络
.\tools\build.ps1 -Project gtest
# 如果不想编辑统一配置，也可以临时覆盖 Qt Kit 路径
.\tools\build.ps1 -Project qt -QtPrefix 'D:/Qt/6.11.1/msvc2022_64'
# 构建价格监控项目，路径从 tools/qt-toolchain.json 读取
.\tools\build.ps1 -Project price-monitor -Configuration Debug
.\tools\build.ps1 -Project qt-learning-studio -Configuration Debug
# 构建四个 Qt 前沿实战项目
.\tools\build.ps1 -Project edge-observatory,local-knowledge-vault,agent-workbench,price-monitor -Configuration Debug
# 或用 -IncludeQt 构建所有带 Qt 标记的项目
.\tools\build.ps1 -IncludeQt -Configuration Debug
```

`-Project` 可接收多个逗号分隔的 key，包括 `qt-learning-studio`、`price-monitor`、`edge-observatory`、`local-knowledge-vault` 和 `agent-workbench`。默认跳过需要额外环境的 GTest 和 Qt；`specialization` 默认仅编译不依赖 Qt 的 04–06，`game` 默认验证核心游戏实验与规则。构建摘要及每个项目状态写入 `.build/verification-report.json`。VS 多配置生成器会把程序放在各自构建目录下的 `Release/` 或 `Debug/` 子目录。

Linux/macOS 可按子项目 README 用 CMake 构建；部分题目仅适用于 Windows。跨平台边界和首次迁移的路径设置见[配置与迁移说明](docs/新电脑配置与迁移说明.md)。

默认构建不等于所有练习已完成：I/O 题目大多只有题目说明；GoogleTest 初始没有实际用例；线程和网络还需手动运行；可选 Qt/TLS/Fuzzer 需要相应工具链。

## 内容索引

| 内容 | 入口 |
|---|---|
| Git 从入门到进阶实战 | [00-git-practice](<00-git-practice/README.md>) · [练习路线](<00-git-practice/docs/进阶练习路线.md>) |
| 基础笔记、图片与 PDF | [01-cpp-basics-notes](01-cpp-basics-notes/) |
| 基础笔记可运行 Demo 与覆盖/勘误 | [15 节 C++ 基础 Demo](01-cpp-basics-notes/demos/README.md) · [覆盖矩阵与查缺补漏](01-cpp-basics-notes/demos/覆盖矩阵与查缺补漏.md) |
| 计算机组成原理与 x64 汇编 | [14 节组成原理/原生汇编 Demo](15-computer-architecture-and-assembly/README.md) · [学习地图](15-computer-architecture-and-assembly/docs/00-learning-map.md) |
| 必备知识体系 | [C++必备知识点与掌握清单](C++必备知识点与掌握清单.md) |
| 工具与软件使用 | [C++学习工具与软件使用指南](C++学习工具与软件使用指南.md) |
| 缺口盘点与路线 | [学习内容缺口与建议路线](学习内容缺口与建议路线.md) |
| 工作能力与日常技巧 | [工作能力补全路线](工作能力补全路线.md) · [C++/Qt 工作实操](16-workplace-cpp-practice/README.md) |
| Qt 桌面到 GPU 进阶实操 | [8 节按推荐顺序编号的 Demo](17-qt-desktop-to-gpu/README.md)：Qt → SQLite → HTTP → 安全 → 性能 → 计组汇编 → OpenGL → Vulkan |
| 游戏客户端与 Unreal 路线 | [游戏开发学习路线](游戏开发学习路线.md) · [18 游戏开发练习](18-game-development/README.md)：数学、时间步、战斗、寻路、同步、对象池、可玩 Qt 原型与 Unreal 作品任务 |
| 现代 C++11–23 | [02-cpp-modern-features](02-cpp-modern-features/README.md) |
| 数据结构与算法 | [03-cpp-data-structures-and-algorithms](03-cpp-data-structures-and-algorithms/README.md) |
| 文件 I/O | [05-cpp-file-io-practice](05-cpp-file-io-practice/README.md) |
| 并发与进程 | [06-cpp-concurrency-practice](06-cpp-concurrency-practice/README.md) |
| 网络 | [07-cpp-networking-practice](07-cpp-networking-practice/README.md) |
| GoogleTest | [04-gtest-practice](04-gtest-practice/README.md) |
| SOLID 与对象设计 | [08-cpp-oop-and-solid](08-cpp-oop-and-solid/README.md) |
| CMake/依赖/性能 | [09-cpp-engineering-and-dependencies](09-cpp-engineering-and-dependencies/README.md) |
| 安全与健壮性 | [10-cpp-security-and-robustness](10-cpp-security-and-robustness/README.md) |
| 完整 CLI 项目 | [11-cpp-task-manager](11-cpp-task-manager/README.md) |
| Qt6 | [12-qt-cpp-learning](12-qt-cpp-learning/README.md) |
| Qt/C++ 前沿综合练手项目 | [项目总览](14-qt-frontier-projects/README.md) · [全量知识覆盖矩阵](14-qt-frontier-projects/coverage-matrix.md) |
| 从零搭建大模型式 Qt 学习工作台 | [Qt Learning Studio](13-qt-learning-studio/README.md) · [00 课程地图](13-qt-learning-studio/docs/00-课程地图与覆盖清单.md) · [01 环境与空窗口](13-qt-learning-studio/docs/01-环境与空窗口.md) |
| 验证边界 | [验证记录](docs/验证记录.md) |
| 维护规则 | [CONTRIBUTING.md](CONTRIBUTING.md) |
| 新电脑环境 | [配置与迁移说明](docs/新电脑配置与迁移说明.md) |

## 建议学习顺序

希望围绕一个界面项目学习时，先读 [00 课程地图](13-qt-learning-studio/docs/00-课程地图与覆盖清单.md)，再按 `01`–`16` 的文件名顺序逐课推进，并回到对应练习。希望先系统补 C++ 基础时，先用 `00` 学 Git 保存和恢复进度，再读 `01` 原始笔记并运行逐课 Demo。

1. `00-` Git 使用 Demo：在隔离沙盒练状态、提交、分支、合并冲突、恢复和协作。
2. `01-` 基础笔记和 [15 节逐课 Demo](01-cpp-basics-notes/demos/README.md)，按[覆盖矩阵](01-cpp-basics-notes/demos/覆盖矩阵与查缺补漏.md)回查。
3. `02-` 现代 C++，然后用 `03-` 算法与 `04-` GoogleTest 建立数据结构和测试基础。
4. 依次做 `05-` 文件 I/O、`06-` 并发与进程、`07-` 网络。
5. 再进入 `08-` SOLID、`09-` 工程化、`10-` 安全和 `11-` 任务管理器综合项目。
6. 完成 `12-` Qt Widgets/Quick 路线，最后用 `13-` Qt Learning Studio 汇总这些能力。
7. 再做 14-qt-frontier-projects：Edge Observatory → Local Knowledge Vault → Agent Workbench，按项目 README 完成分阶段验收。

组成原理与汇编作为基础支线：读完 `01-` 中的整数、数组、指针和函数后，就可以提前进入 [15-computer-architecture-and-assembly](15-computer-architecture-and-assembly/README.md)。按其 01–14 子目录顺序学习，再把字节序、缓存、栈和 ABI 与现代 C++、算法、并发联系起来；不要求先完成 Qt。该模块加入统一构建，`-Project architecture -Configuration Debug` 可运行全部适用自检。

工作习惯从基础阶段开始穿插：[工作能力补全路线](工作能力补全路线.md) 按目前课程实现情况排优先级；[16-workplace-cpp-practice](16-workplace-cpp-practice/README.md) 提供缺陷复现、回归测试、结构化日志、重试/幂等与 SQLite 实操，以及构建诊断、Qt、协作发布和 Linux 手册。统一 key 为 `workplace`，本地脚本默认 Debug。

方向深化按 [17-qt-desktop-to-gpu](17-qt-desktop-to-gpu/README.md) 的 01–08 学习：先 Qt 模型与后台任务，再 SQLite、HTTP 后端/客户端，随后做输入安全、性能测量与计组汇编，最后选修 OpenGL、Vulkan。每节都有可运行参考和改造练习；本地 `tools/Practice.ps1` 默认 Debug，支持逐课重编/运行/自检，图形课使用真实 GPU 管线。

根目录没有单一 CMakeLists；每个练习是独立项目。选项目子目录打开 CMakeLists，或使用统一 PowerShell 脚本。脚本通过只读/临时测试验证已注册的自动化检查；网络交互、Qt GUI 和尚未实现的题目仍要按各自 README 手工完成。构建通过不代表练习已掌握。

准备转游戏行业时，推荐按[游戏开发学习路线](游戏开发学习路线.md)选择 C++ 客户端 / Unreal 主线。新增 [18-game-development](18-game-development/README.md) 先做六个核心实验，再运行可玩的 Orbit Arena，最后按 Unreal 任务书制作引擎作品。先完成可玩闭环，GPU 深化可以作为后续选修；每节都标明已有代码与尚需自己完成的扩展。
