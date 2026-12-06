# C++ 学习工具与软件使用指南（Windows）

本指南根据 `所有练习demo` 里的内容整理，目标是让你知道每种工具解决什么问题、何时需要用，以及怎样把它接入现有练习。无需一次安装全部软件：先用已经具备的 Visual Studio、CMake 和 Git，把课程跑起来；遇到对应主题再装可选工具。

## 本机工具盘点

生成这份指南时，来源电脑上检查到 Visual Studio 2022/18、CMake、Git、VS Code 和 Qt 6.11.1；其它按需工具当时未出现在 PATH 中。该清单只是来源电脑的快照，换电脑时以新机实际安装为准，不代表仓库要求相同盘符或软件版本。

## 推荐分层

| 优先级 | 工具 | 用途 |
|---|---|---|
| 必备 | Visual Studio（已安装） | MSVC 编译器、CMake 项目、调试器、测试窗口、性能分析器 |
| 必备 | CMake（已安装） | 配置和构建各个练习项目 |
| 必备 | Git（已安装） | 版本记录、分支、回退和代码差异 |
| 推荐 | VS Code（已安装） | 轻量阅读/编辑、CMake Tools、Git Diff；可与 Visual Studio 并用 |
| 按项目 | Qt Creator | Qt Widgets、QML 和 Qt Kit 的配置与运行 |
| 按需 | vcpkg | C++ 第三方库管理，与 CMake toolchain 配合 |
| 质量工具 | LLVM 工具集 | clang-format、clang-tidy、Clang 编译器、libFuzzer |
| 质量工具 | GoogleTest + CTest | 写自动化测试、发现和运行测试 |
| 进阶 | Wireshark/Npcap | 抓包观察 TCP/UDP、DNS、TLS 握手 |
| 进阶 | Doxygen | 从注释生成 API 文档 |

## 1. Visual Studio：主要开发环境

建议用 Visual Studio 2022 或更新版本。打开 **Visual Studio Installer → 修改**，确认安装“使用 C++ 的桌面开发”、Windows SDK 和 CMake 工具。建议加入 C++ AddressSanitizer（安装器支持时）。不必同时安装多个版本的编译器；本机已有 VS 2022 和 VS 18，可以选择一个作为主要环境，避免同一项目在两个工具链间切换导致缓存混乱。

打开练习：**文件 → 打开 → 文件夹**，选择包含 `CMakeLists.txt` 的具体项目目录。等 CMake 配置完成，在启动项选目标，按 Ctrl+F5 运行；F5 调试。调试时常用：

- 在目标行左边点一下设断点；F10 单步越过，F11 进入函数，Shift+F11 跳出。
- 打开 **调试 → 窗口 → 调用堆栈/局部变量/监视**，查看函数调用路径和变量变化。
- `Debug` 便于断点和诊断；性能测试用 `Release`，不要拿 Debug 的速度做结论。
- 性能分析：**分析 → 性能探查器**，先选 CPU Usage 或 Memory Usage，再用相同输入运行并定位热点/分配。

适用：所有 CMake 项目、GTest、线程进程和网络练习。Qt 项目也可以用 Qt Creator 管理套件，减少 Qt 与编译器 ABI 配错的问题。

### Windows 控制台中文输出

C++ 源文件和窄字符串统一按 UTF-8 编译，Windows 控制台输入、输出代码页也需要设为 UTF-8。仓库中的控制台示例通过 `common/console_utf8.hpp` 在启动时设置；新建的命令行 target 请沿用这个初始化，并在 CMake 中包含 `common/Utf8.cmake`。Qt Widgets/QML 的界面文本由 Qt 字符串处理，不需要改系统控制台代码页。

如果运行旧构建或自己的程序仍看到乱码，先在同一个终端运行 `chcp 65001`，重新构建，再启动 exe。设置代码页只影响当前控制台会话；窄字符串、源码文件和编译器执行字符集也必须保持 UTF-8，单独设置其中一项不能修复整条输出链路。

## 2. CMake 和 CTest：构建与测试入口

你目录中的项目均可从各自项目根目录运行。PowerShell 示例：

```powershell
cmake -S . -B build
cmake --build build --config Release
ctest --test-dir build -C Release --output-on-failure
```

`-S .` 指当前源码目录，`-B build` 把生成文件放入 build；`--config Release` 对 Visual Studio 这类多配置生成器选择 Release；CTest 负责发现并运行项目注册的测试。配置只需在改 CMake 设置或清理缓存后重新做，日常改代码通常只需 build + test。

仓库的 C++ 源文件和窄字符串统一使用 UTF-8。Windows 控制台程序通过 `common/console_utf8.hpp` 在启动时把控制台输入/输出代码页设为 UTF-8，项目 CMake 通过 `common/Utf8.cmake` 设置编译器源字符集和执行字符集。新加命令行程序时也要初始化控制台；否则 Windows 默认代码页 936 会把 UTF-8 字节显示成乱码。运行手工旧构建时，可先在终端执行 `chcp 65001`，随后重新构建并启动。

工程化项目提供 CMake Presets：

```powershell
cd "09-cpp-engineering-and-dependencies"
cmake --list-presets
cmake --preset vs-debug
cmake --build --preset debug
ctest --preset debug
```

若 Visual Studio 版本不同，先 `cmake --list-presets` 看本机支持情况；也可继续使用普通 `cmake -S/-B` 命令。Visual Studio 和命令行不要对同一个 build 目录切换生成器，换生成器时使用新的 `-B` 路径。

## 3. Git：保护学习过程

Git 记录每次可工作的变化，适合练习算法、重构和修复缺陷。先在具体练习项目目录初始化自己的仓库，不要把整个 Desktop/`所有练习demo` 根目录当成单一仓库：里面已有多个独立项目和构建目录。

```powershell
git init
git status
git add CMakeLists.txt README.md src include
git commit -m "完成第一阶段练习"
git diff
git log --oneline
```

`git status` 看工作区；`git diff` 看具体改动；每完成一个小目标提交一次。提交前确认 `.gitignore` 已忽略 `build/`、`out/`、`.vs/` 和生成的数据库/临时文件，避免提交二进制、个人数据或构建缓存。已有练习项目的忽略规则各不相同，先检查再初始化。

## 4. VS Code：轻量编辑（可选）

已有 VS Code 时，可安装微软的 **C/C++**、**CMake Tools** 和 **CMake** 扩展。打开某个练习目录后，CMake Tools 通常会发现 `CMakeLists.txt`；选择编译器 kit，运行 Configure、Build、CTest。也可以在 VS Code 集成终端执行上一节命令。

建议把 Visual Studio 当作当前 Windows/MSVC 练习的主要调试器，把 VS Code 用于快速阅读、编辑和 Git Diff。不要同时让两个 IDE 改写同一个 CMake cache。

## 5. Qt Creator：Qt 专用工作流

本机有 Qt 6.11.1。安装 Qt Creator 后，在 **Preferences/设置 → Kits** 检查 Qt 版本、编译器和调试器是同一套，例如 Qt 的 `msvc2022_64` 要搭配 MSVC，而不是 MinGW。打开 `12-qt-cpp-learning/CMakeLists.txt`，选 Desktop Kit，配置完成后运行。

如果提示找不到 Qt 模块，确认对应 Qt 组件已安装；网络、SQL、Quick 等练习是可选构建项，启用相应 CMake 开关。Qt 主程序使用 Widgets；Qt Quick/QML 练习要选装 Quick/QML 模块。以 Qt Creator 显示的 Kit 为准，不要把系统另一套 `qmake` 路径混进当前构建。

## 6. 第三方库：vcpkg、FetchContent 和 GoogleTest

`09-cpp-engineering-and-dependencies` 已提供 vcpkg manifest 示例、可选 FetchContent 示例和不依赖第三方库的默认测试。第一次练习优先跑默认模式；只有要练依赖管理时才联网获取库。

安装 vcpkg（推荐使用官方仓库说明；以下是常见的本机克隆步骤）：

```powershell
$vcpkgRoot = Join-Path $env:USERPROFILE "dev\vcpkg"
git clone https://github.com/microsoft/vcpkg.git $vcpkgRoot
& (Join-Path $vcpkgRoot "bootstrap-vcpkg.bat")
```

配置项目时指定 toolchain 文件：

```powershell
cmake -S . -B build-vcpkg `
  -DCMAKE_TOOLCHAIN_FILE="$vcpkgRoot\scripts\buildsystems\vcpkg.cmake"
```

依赖版本放在 `vcpkg.json`，让项目可重复配置；提交前检查许可证和依赖来源。练习中的 FetchContent 可以这样启用：

```powershell
cmake -S . -B build-gtest -DPRACTICE_FETCH_GTEST=ON
cmake --build build-gtest --config Release
ctest --test-dir build-gtest -C Release --output-on-failure
```

这会从网络取 GoogleTest；默认 OFF，不影响离线构建。GoogleTest 是测试框架，CTest 是测试运行器/调度器，两者职责不同。现有 `04-gtest-practice` 项目也用 CMake 拉取 GoogleTest，首次配置需要网络。

## 7. 格式、静态检查和 Sanitizer

安装 LLVM 可获得 Clang、`clang-format`、`clang-tidy` 和部分平台上的 libFuzzer。可用 winget 搜索后安装：

```powershell
winget search LLVM
winget install --id LLVM.LLVM -e
```

安装完成后重开终端，确认 `clang-format --version`、`clang-tidy --version`。格式化单个文件：

```powershell
clang-format -i .\src\main.cpp
clang-tidy .\src\main.cpp -- -std=c++20 -I.\include
```

先用 `git diff` 检查格式化结果，避免一开始对整份历史代码做大面积格式变更。`clang-tidy` 规则在 [工程化项目 .clang-tidy](<09-cpp-engineering-and-dependencies/.clang-tidy>)。

工程化项目支持 AddressSanitizer；GCC/Clang 还启用 UndefinedBehaviorSanitizer：

```powershell
cmake -S . -B build-asan -DPRACTICE_ENABLE_ASAN=ON
cmake --build build-asan --config Debug
ctest --test-dir build-asan -C Debug --output-on-failure
```

MSVC AddressSanitizer 需安装器提供的组件。ThreadSanitizer 主要用于支持的 Clang/GCC 工具链，并须单独构建，不能与 ASan 同时启用。建议先用普通测试复现，再用 sanitizer 定位；不要把 sanitizer 构建的速度用于性能比较。

## 8. 网络练习：Wireshark

需要 Wireshark 和 Npcap（安装时允许 Npcap 捕获组件）。运行本机 TCP demo server，再用客户端连接；在 Wireshark 选择正在使用的网卡或 Npcap Loopback Adapter，过滤器可写 `tcp.port == 9000`、`udp.port == 9001` 或 `dns`。选中连接后用 **Follow → TCP Stream** 查看字节流，观察 TCP 分段不等于应用消息边界；分帧练习还可查看长度前缀。TLS 流量只能看握手、证书等公开元数据，默认不能解密应用数据。

安装可以先运行 `winget search Wireshark` 确认软件源和包 ID；首次抓本机回环流量时选择 Loopback 接口。抓包可能包含账号、令牌或个人数据，不要把未经处理的 pcap 上传或提交仓库。

## 9. 文档与性能工具

- **Doxygen**：给 public API 写 `///` 注释，使用 Doxywizard 或配置文件生成 HTML API 文档；只给稳定接口写文档，避免重复代码实现。
- **Visual Studio Profiler**：Release 模式跑 `algorithm_benchmark`，先用 CPU Usage 找热点，再用 Memory Usage 查分配。
- **Google Benchmark**：正式比较复杂基准时再引入；当前工程有教学用计时样例，报告多次运行的中位数、编译器、CPU、输入规模。
- **Windows Performance Recorder/Analyzer**：需要系统级 CPU、线程、I/O 跟踪时再使用；入门阶段先用 VS Profiler 即可。

安装可用 `winget search Doxygen` 查询。Linux/macOS 上常用 `perf` 或 Instruments；这些不是本机 Windows 练习的必装项。

## 10. 按已有项目选择工具

计算机组成原理和汇编课程位于 [15-computer-architecture-and-assembly](15-computer-architecture-and-assembly/README.md)。模块自带的 Build-Demos.ps1 会选择本机 VS 生成器，默认 Debug，传 -Lesson 01 -Run 即可构建并运行一节。Windows x64 原生汇编使用 MASM，机器码反汇编用 dumpbin；VS 可通过寄存器、内存和反汇编窗口观察。Linux x86-64 对应 GAS 和 objdump。

| 练习 | 推荐工具组合 | 第一次操作 |
|---|---|---|
| `00-git-practice` | Git for Windows + PowerShell | 从仓库根目录执行启动脚本；它在 `.build/git-learning/` 创建独立仓库和本地 remote，先跟练 00–06 |
| `01-cpp-basics-notes/demos` | Visual Studio + CMake + CTest | `.	oolsuild.ps1 -Project basics`，再运行 `cpp_notes_demo day01` 或 `all` |
| `02-cpp-modern-features` | Visual Studio + CMake + CTest | 用 `build_windows.ps1` 或 README 指定目标构建单题 |
| `03-cpp-data-structures-and-algorithms` | Visual Studio + CTest；进阶加 GoogleTest | `dsa_practice.exe list`，再运行 `all` |
| `04-gtest-practice` | Visual Studio + GoogleTest + 测试资源管理器 | 首次配置允许 CMake 下载依赖，写完用例后刷新测试发现 |
| `05-cpp-file-io-practice` | Visual Studio + CMake + 文件资源管理器/PowerShell | 先读项目 README，运行单题目标；破坏性输入只在 sandbox 做 |
| `06-cpp-concurrency-practice` | Visual Studio 调试器 + 线程窗口；进阶 Clang/GCC TSan | 用断点观察线程调用栈和共享状态，不靠 sleep 判断正确性 |
| `07-cpp-networking-practice` | 两个终端 + Wireshark | 先开 server，再连 client，随后观察 TCP/UDP 包 |
| `12-qt-cpp-learning` | Qt Creator + 匹配的 Qt Kit | 打开 CMakeLists，确认 Kit 后从 Widgets 主程序开始 |
| 安全/工程化项目 | CMake + CTest + sanitizer + clang-tidy | 先通过默认 CTest，再启用可选工具 |

## 推荐的日常循环

新增 [工作实操与工具课](16-workplace-cpp-practice/README.md)：Practice.ps1 默认 Debug，-Run 打印实际结果，-Test 跑自检；Diagnose-Build.ps1 只读检查 CMake 缓存、exe 路径/时间/摘要，不改缓存。先学习定位“终端 → 构建 → 运行”的对应关系，再补 SQL、日志、Qt 调试和交付记录。

1. 先读当前项目 README 和题目要求，确认编译器/标准版本。
2. 在项目目录 Configure 一次，然后只构建正在练习的目标。
3. 先运行正常用例，再测空输入、边界值、失败路径和资源上限。
4. 对错误使用断点/调用栈；对内存或未定义行为用 sanitizer；对性能先做基线测量。
5. 查看 `git diff`，确认没有把 build、数据库、密钥或个人数据加进提交，再记录阶段性结果。

## 安装命令说明

可选软件用 `winget search <名称>` 先确认来源和 Package ID，再用 `winget install --id <ID> -e` 安装。工具名/安装包可能变化，以 winget 查询结果或软件官网为准。Visual Studio 的 C++ 工作负载、Windows SDK 和 Qt 套件建议通过各自 Installer/官方安装器管理。已在本机发现的 CMake、Git、VS、Qt 不需要重复安装。
