# 从 Qt 桌面到 GPU：按用途安排的 8 节进阶练习

从仓库根目录运行 `.\tools\build.ps1 -Practice gpu -Configuration Debug` 构建本项目的可视化练习。Visual Studio 生成器默认将程序放在 `.build/numbered/practice-gpu/Debug/Debug/gpu_practice.exe`。

工作台现有 **15 节**。点「项目实作」，可修改后台任务、HTTP、OpenGL 顶点或 Vulkan GLSL，右侧直接显示本次代码生成的表格或真实图形。 [课程设计](workbench/课程设计.md)

这套课接在基础 C++、Qt Widgets 和第 16 模块之后。先把一个桌面应用的数据、异步和错误处理做完整，再研究它为什么快、机器怎样执行，最后进入图形编程。

学习顺序按依赖和实用程度排，不按方向名称排。每个编号目录都有能运行的参考代码，以及你需要自己完成的练习。它们是独立实验，尚未合成一个完整产品。

## 学习路线

| 顺序 / 入口 | 先解决的问题 | 推荐掌握程度 |
|---|---|---|
| [01 Qt 桌面深化](01-qt-model-worker/README.md) | 数据多了怎么展示？后台处理时窗口怎样保持响应？ | 主线，能独立改模型、过滤、取消和关闭流程 |
| [02 SQLite 数据库](02-sqlite-repository/README.md) | 任务如何落盘？批量失败和旧版本数据怎么办？ | 主线，掌握绑定参数、事务、迁移、连接生命周期 |
| [03 网络与后端](03-http-backend-client/README.md) | 客户端怎样请求服务？超时重试会不会重复创建？ | 主线，跑通真实请求，理解分段读取和幂等 |
| [04 可靠性与输入安全](04-input-security/README.md) | 长度、格式和资源上限在哪里检查？ | 主线，正常输入和拒绝路径都要验证 |
| [05 性能测量](05-performance-lab/README.md) | 程序慢在哪里？怎样证明优化有效？ | 工作常用，先会测量，再做局部优化 |
| [06 计组与汇编深化](06-architecture-assembly/README.md) | C++ 怎么变成指令？函数参数怎么传？ | 理解与调试为主，需要时再深入 |
| [07 OpenGL](07-opengl-triangle/README.md) | 顶点怎样经过着色器变成像素？ | 图形方向入口，兴趣或岗位需要时继续 |
| [08 Vulkan](08-vulkan-triangle/README.md) | 图形管线、命令缓冲和资源寿命怎样显式管理？ | 选修，先完成 OpenGL 与基础图形数学 |

```mermaid
flowchart LR
    A[01 Qt 模型与后台任务] --> B[02 SQLite 持久化]
    B --> C[03 HTTP 客户端与后端]
    C --> D[04 可靠性与输入安全]
    D --> E[05 性能测量]
    E --> F[06 计组与汇编]
    F --> G[07 OpenGL]
    G --> H[08 Vulkan]
```

数据库放在网络前面，是为了先写好数据层，再让 HTTP 接口调用它。性能放在安全和正确性之后，是为了避免测量一个结果都不正确的程序。汇编基础可以提前穿插第 [15 模块](../15-computer-architecture-and-assembly/README.md)；这里的 06 是深化，不是要求你学完 Qt 才能学计组。

## 环境和第一条命令

以下命令在仓库根目录的 PowerShell 执行。终端已经在这里，就不需要再 `Set-Location`。如果不在，先用 `Set-Location '你的仓库路径'` 切换一次；它只改变当前终端位置，通常没有输出。

核心 04–06：CMake 3.21+、C++17 编译器；Windows 脚本自动选择已安装的 VS C++ 工作负载。01–03、07 另需 Qt 6.5+ 的 Core / Widgets / Test / Sql / Network / OpenGL / OpenGLWidgets。08 另需 Vulkan 开发头文件、Qt ShaderTools 的 `qsb`，以及支持 Vulkan 的显卡驱动。

```powershell
.\17-qt-desktop-to-gpu\tools\Practice.ps1 -List
.\17-qt-desktop-to-gpu\tools\Practice.ps1 -Lesson 01 -Run
```

第一条列出编号、主题和 target，不编译。第二条配置、编译、部署并打开任务工作台，默认 **Debug**；关闭窗口后命令结束。脚本能识别 PATH 上的 qmake，以及各盘 `Qt`、`QTforGui/qt` 下常见的版本/kit 布局。多个 kit 时需要明确指定：

```powershell
.\17-qt-desktop-to-gpu\tools\Practice.ps1 -Lesson 01 -Run -QtPrefix 'D:/Qt/6.11.1/mingw_64'
```

把示例路径换成你安装的 kit，目录中应有 `lib/cmake/Qt6/Qt6Config.cmake`。MinGW Qt 必须配对应的 MinGW；MSVC Qt 配 MSVC。多个 MinGW 工具链时，用 `-Compiler '对应的g++.exe路径'` 指定，必要时传 `-Ninja 'ninja.exe路径'`。不要把 MinGW Qt 和 MSVC 编译器混在一起。

脚本的 Debug 指自己的 C++ 代码。有些 Qt 安装只提供 Release 库，CMake 会映射到可用库；脚本依据实际链接的 Qt6Core 文件选择部署插件。仍然能调试自己的代码；若要单步进入 Qt 库，需要另装匹配的调试符号/Debug 库。

如果系统拦截本地脚本，可在同一命令前使用 `powershell -NoProfile -ExecutionPolicy Bypass -File`，再接脚本路径和参数；只对这个 PowerShell 进程生效。

## 每次修改后怎么重编

```powershell
.\17-qt-desktop-to-gpu\tools\Practice.ps1 -Lesson 02 -Run
.\17-qt-desktop-to-gpu\tools\Practice.ps1 -Lesson 02 -Test
.\17-qt-desktop-to-gpu\tools\Practice.ps1 -Lesson 02
```

分别表示“重编并运行”“重编并自检”“只重编”。这三条是不同用法，按需要选一条。编译失败时脚本停止；运行前打印 `Run: 完整exe路径`。`ninja: no work to do` 或 MSBuild 没有重新编译消息，表示该 build 中源码没有变化。

自检默认只显示结果；想看程序里的实际值，选 `-Run`，或在脚本打印的 build 路径运行 `ctest --test-dir '该路径' -C Debug -V`。`-V` 会显示通过用例的输出。

核心构建目录是 `.build/numbered/specialization/Debug`。Qt 构建使用 `Debug-qt-<版本>-<kit>`；VS 的 exe 再放进 `Debug/` 子目录，Ninja 的 exe 直接在构建目录中。**01-qt-model-worker 等是源码目录，exe 在 .build 中是正常的。**

已经配置好之后，也可以直接使用 CMake；例如核心 04：

```powershell
cmake --build .\.build\numbered\specialization\Debug --config Debug --target path04_security
& .\.build\numbered\specialization\Debug\Debug\path04_security.exe
```

第一条只重编指定 target，第二条启动它；这里的第二条是 Windows VS 多配置路径。手动选择的生成器不同，就用实际打印的路径。修改其他模块的源码，不会更新本模块的 exe。

## 批量检查与图形检查

```powershell
.\17-qt-desktop-to-gpu\tools\Practice.ps1 -Lesson all -Test
.\17-qt-desktop-to-gpu\tools\Practice.ps1 -Lesson all -WithQt -Test
.\17-qt-desktop-to-gpu\tools\Practice.ps1 -Lesson 07 -Smoke
.\17-qt-desktop-to-gpu\tools\Practice.ps1 -Lesson 08 -Smoke -FetchVulkanHeaders
```

| 命令 | 做什么 / 预期 |
|---|---|
| 第一条 | 只检查不依赖 Qt 的 04–06，3 项测试 |
| 第二条 | 加上 Qt，常规 6 项测试；07 只编译，08 按依赖是否可用编译 |
| 第三条 | 真正打开 OpenGL 窗口，读取中心像素并退出；成功打印 renderer、像素值和 PASS |
| 第四条 | 首次联网获取固定版本 Vulkan 头文件，编译 SPIR-V，真正绘制并检查 Vulkan 三角形 |

已有 Vulkan SDK 时无需下载；可传 `-VulkanHeaders 'SDK/Include'`，或使用 `VULKAN_SDK` 环境变量。`-FetchVulkanHeaders` 每次明确传入；脚本不会默认下载依赖。想把两种图形检查加入整套 CTest，用：

```powershell
.\17-qt-desktop-to-gpu\tools\Practice.ps1 -Lesson all -WithQt -Test -GpuTests -FetchVulkanHeaders
```

完整环境共 8 项测试。图形测试需要可用的桌面会话和驱动，不能用 offscreen 插件替代；退出码 77 显示 SKIP，表示没有完成画面验证。`UNAVAILABLE` 表示该 target 未生成，也不算通过。

`-Snapshot '.build/triangle.png'` 可用于 01、07、08：运行、保存画面并退出。01 保存完整窗口；07、08 保存 GPU 帧缓冲。输出路径相对当前终端目录。

## VS / Qt Creator 与手动 CMake

在 Qt Creator 中打开本目录 `CMakeLists.txt`，选择匹配的 Desktop Kit，把 `COURSE_WITH_QT` 设为 ON。Qt 的 kit 是 MSVC 才使用 Visual Studio 的 MSVC 构建；只有 MinGW Qt 时，使用 Qt Creator 或本脚本。04–06 在 VS 中可以直接选 target、Debug 配置构建调试。

不用脚本也可以配置核心工程，三条命令依次配置、编译、测试：

```powershell
cmake -S .\17-qt-desktop-to-gpu -B .\.build\specialization-manual -DCMAKE_BUILD_TYPE=Debug
cmake --build .\.build\specialization-manual --config Debug
ctest --test-dir .\.build\specialization-manual -C Debug --output-on-failure
```

Qt 工程另传 `-DCOURSE_WITH_QT=ON -DCMAKE_PREFIX_PATH='你的Qt kit'`，选择匹配编译器；Windows 运行前执行该 kit 的 `windeployqt`。脚本会顺序部署 Qt DLL 和插件；离开脚本后直接运行 MinGW 核心 exe，也需要相应 MinGW 运行库。

## 做到什么程度算完成

每节按“运行参考 → 读数据流 → 自己改 → 加失败输入 → 记录结果”推进。参考代码已实现 README 中“已有”的部分，“你来做”仍是练习，不会因为 CTest 全绿就自动完成。

主线验收项目：把 01 的模型接到 02 仓储，接入 03 的异步请求；失败时界面能恢复，重试不会重复创建，关闭时后台任务能退出，重开后任务还在。不要在 GUI 线程里照搬测试客户端的嵌套事件循环。

OpenGL、Vulkan 作为后续选修。当前三角形课没有实现纹理、模型加载、复杂同步或完整引擎；逐课说明列了合理的下一步。

第三方：Qt 使用你本机安装的版本与许可证；Vulkan-Headers 固定 v1.3.290（Apache-2.0 OR MIT），下载来源为 KhronosGroup 官方仓库，SHA256 固定于 CMake。只下载头文件，不安装驱动、不修改系统。qsb 生成 SPIR-V；不提交 SDK、DLL 或生成的二进制。

平台实测范围见 [验证记录](docs/validation.md)。旧练习答案保留在原模块，新增参考代码集中在本目录。
