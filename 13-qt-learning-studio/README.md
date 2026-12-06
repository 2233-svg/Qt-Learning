# Qt Learning Studio

一个从零搭建的 Qt 6 Widgets 学习工作台：界面借鉴常见大模型客户端，课程内容来自 `Qt-Learning` 仓库。文件名前缀表示学习顺序：先读 `docs/00-课程地图与覆盖清单.md`，再从 `docs/01-环境与空窗口.md` 开始。当前代码是第 01 课原型，包含对话布局、文件名搜索、完整课程目录浏览和系统默认程序打开资料；它还没有接入真实大模型。

## 环境

- Qt 6.5 或更新版本，安装 Widgets 模块。
- 与 Qt Kit 匹配的 C++ 编译器。Windows 可选 MSVC Kit 或 Qt 自带的 MinGW Kit。
- CMake 3.21 或更新版本。

Qt 库和编译器必须来自 ABI 匹配的 Kit。MSVC Qt 配 MSVC；MinGW Qt 配同版本系列的 MinGW。安装后优先用 Qt Creator 打开本目录的 `CMakeLists.txt`，选择对应的 Desktop Kit 并运行。

本机验证发现 Qt 6.11.1 MinGW 的 MOC 在包含中文的源码/构建路径下可能报 `Cannot create ... moc_mainwindow.cpp`。遇到此错误时，把仓库克隆到短 ASCII 路径，并使用新的构建目录重新配置；详见[新电脑配置与迁移说明](../docs/新电脑配置与迁移说明.md)。

## 命令行构建

以下命令在 **Qt-Learning 仓库根目录**执行。先把环境变量 `QT_CMAKE_PREFIX` 设置为当前 Qt Kit 的实际根目录（其中应包含 `lib/cmake/Qt6`）。从 Qt Creator Terminal 或匹配编译器的开发者终端运行，确保该 Kit 的编译器和 Qt `bin` 已进入当前终端的 PATH：

```powershell
cmake -S .\13-qt-learning-studio -B .\.build\studio-numbered `
  -DCMAKE_PREFIX_PATH="$env:QT_CMAKE_PREFIX"
cmake --build .\.build\studio-numbered --config Debug
```

Visual Studio 多配置生成器下，启动时可直接将当前仓库路径作为课程目录：

```powershell
& .\.build\studio-numbered\Debug\qt_learning_studio.exe --course-root "$PWD"
```

MinGW Kit 推荐在配置时加 `-G Ninja -DCMAKE_BUILD_TYPE=Debug`，并确认 Ninja 与匹配的 MinGW 编译器在当前终端 PATH 中。此时启动命令为：

```powershell
& .\.build\studio-numbered\qt_learning_studio.exe --course-root "$PWD"
```

切换编译器或生成器时使用新的构建目录。也可以不传 `--course-root`，启动后点右侧“选择 Qt-Learning 文件夹…”。源码不包含本机安装路径；普通终端直接启动时需要当前 Kit 的运行库与平台插件，发布前需按 [Qt 部署文档](https://doc.qt.io/qt-6/windows-deployment.html) 部署并在干净环境验证。

## 课程设计

完整覆盖表和 `01`–`16` 每一课的目标、仓库来源与验收标准都放在 [`docs/00-课程地图与覆盖清单.md`](docs/00-课程地图与覆盖清单.md) 及其按序号命名的章节文件中。项目保持独立；工作台不复制或写入课程源文件，双击资料时由系统默认程序打开原件。统一 `tools/build.ps1` 尚未注册此新工程，请按本页独立构建。
