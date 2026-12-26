# Qt C++ 从入门到精通：官方文档路线与练习

从仓库根目录运行 `.\tools\build.ps1 -Practice qt -Configuration Debug` 构建本项目的可视化练习。Visual Studio 生成器默认将程序放在 `.build/numbered/practice-qt/Debug/Debug/qt_practice.exe`。

工作台有 **14 节**。改完代码后按 Ctrl+Enter，右侧画板显示实际界面和点选控件的属性。点「项目实作」可修改原应用的任务页或自绘页。 [课程设计](workbench/课程设计.md)

这是一个循序渐进的 **Qt 6.5+ / C++17** 学习工程。主程序只依赖 Qt Widgets；网络、SQL、线程和 Qt Quick 实验分别通过 CMake 开关启用。代码按 Qt 官方文档推荐的 API 用法编写，官方文档是规范来源；每章的链接指向 Qt 6 文档。

## 环境与启动

需要本机安装 Qt **6.5+**。推荐用 Qt Creator 打开本目录的 `CMakeLists.txt`，选择匹配已安装套件的 Desktop Kit，然后运行 `qt_learning_demo`。换电脑后，将仓库根目录 `tools/qt-toolchain.json` 的 `qtPrefix` 改为本机 Kit 根目录。也可以通过 CMake 的 `QT_LEARNING_QT_PREFIX_OVERRIDE` 或统一构建脚本的 `-QtPrefix` 临时指定路径。

命令行方式需使用和 Qt 套件一致的 MSVC 开发者终端（或 Qt Creator Terminal）：

```powershell
cmake -S . -B build -DQT_LEARNING_QT_PREFIX_OVERRIDE="D:/Qt/<version>/<matching-kit>"
cmake --build build --config Debug
.\build\Debug\qt_learning_demo.exe
```

例如 Kit 是 `msvc2022_64` 时，编译器需为兼容的 MSVC；Kit 是 `mingw_64` 时，需用对应 MinGW 编译器。**Qt 库与编译器 ABI 必须匹配。**此仓库的统一 PowerShell 脚本可从当前 Qt Kit 查找 `windeployqt`，并在 Windows 构建后复制运行时文件；新电脑仍要安装开发 Kit 才能重新编译。

> Qt 是双重许可软件。个人学习可按适用许可证使用；分发或闭源商业使用前，请阅读 Qt 官方许可说明。

## 推荐学习顺序

先运行主程序，边读 `src/` 边完成这些练习。每章都先阅读对应官方文档，再改代码、编译并手动验证行为。

| 阶段 | 主题与练习 | 官方文档 |
|---|---|---|
| 00 | Qt Creator、CMake、Qt 模块与应用入口；理解 `QApplication` 和事件循环 | [Getting Started](https://doc.qt.io/qt-6/gettingstarted.html) · [CMake](https://doc.qt.io/qt-6/cmake-get-started.html) |
| 01 | `QWidget`、`QLabel`、`QLineEdit`、`QPushButton`；将水平布局替换为表单布局 | [Widgets Tutorial](https://doc.qt.io/qt-6/widgets-tutorial.html) · [Layout Management](https://doc.qt.io/qt-6/layout.html) |
| 02 | 类型安全 `connect()`、信号/槽、lambda、对象父子关系；增加清空按钮 | [Signals & Slots](https://doc.qt.io/qt-6/signalsandslots.html) · [Object Trees](https://doc.qt.io/qt-6/objecttrees.html) |
| 03 | 菜单、工具栏、状态栏、文件对话框、`QFile`/`QTextStream`；增加“删除选中行” | [Main Window](https://doc.qt.io/qt-6/mainwindow.html) · [QFile](https://doc.qt.io/qt-6/qfile.html) · [QFileDialog](https://doc.qt.io/qt-6/qfiledialog.html) |
| 04 | Model/View；替换成自定义 `QAbstractTableModel`，增加状态列、排序和选择 | [Model/View Programming](https://doc.qt.io/qt-6/model-view-programming.html) |
| 05 | 事件处理和 `QPainter`；试做鼠标交互绘图，并理解绘制应放在 `paintEvent()` | [Painting](https://doc.qt.io/qt-6/paintsystem.html) · [Events](https://doc.qt.io/qt-6/eventsandfilters.html) |
| 06 | Qt Network；在 `labs/network` 将网页请求改成返回 JSON 的 API，检查状态码与错误 | [Qt Network](https://doc.qt.io/qt-6/qtnetwork-index.html) · [QNetworkAccessManager](https://doc.qt.io/qt-6/qnetworkaccessmanager.html) |
| 07 | Qt SQL；由内存 SQLite 改为文件数据库，练习参数绑定、事务和错误处理 | [Qt SQL](https://doc.qt.io/qt-6/qtsql-index.html) · [SQL Programming](https://doc.qt.io/qt-6/sql-programming.html) |
| 08 | 线程与对象线程亲和性；观察 `labs/threads` 工作对象模式，练习取消和安全收尾 | [Threads and QObjects](https://doc.qt.io/qt-6/threads-qobject.html) · [QThread](https://doc.qt.io/qt-6/qthread.html) |
| 09 | Qt Quick/QML；调整 `labs/quick/Main.qml`，再将业务状态移入 C++ `QObject` 暴露给 QML | [Qt Quick](https://doc.qt.io/qt-6/qtquick-index.html) · [C++ and QML](https://doc.qt.io/qt-6/qtqml-cppintegration-topic.html) |
| 10 | 工程化：拆分模块、资源、翻译、测试、部署；给 TODO 模型编写单元测试并部署到干净环境 | [Qt Test](https://doc.qt.io/qt-6/qtest-overview.html) · [Deploying Applications](https://doc.qt.io/qt-6/deployment.html) |

## 可选实验构建

默认配置只构建 Widgets 入门程序。进阶实验单独打开：

```powershell
cmake -S . -B build-network -DQT_LEARNING_QT_PREFIX_OVERRIDE="C:/Qt/6.11.1/msvc2022_64" -DBUILD_NETWORK_LAB=ON
cmake --build build-network --config Debug
```

将 `BUILD_NETWORK_LAB` 换为 `BUILD_SQL_LAB`、`BUILD_THREADS_LAB` 或 `BUILD_QUICK_LAB`，每次启用一个实验。所有实验也可同时打开，但相应 Qt 模块必须已安装。运行网络实验需要联网；SQL 实验使用内存 SQLite；线程实验演示 worker-object 模式。

## 找不到 GTitleBar.cpp 的处理记录

如果错误来自 Qt 安装目录的 `lib/cmake/Qt6Core/Qt6CoreMacros.cmake`，并指向其他项目的 `myQtWindow/project/widget/GTitleBar.cpp`，需要检查这份 Qt 安装脚本。它的通用创建程序函数中曾混入额外源码路径；该函数正常的调用是：

```cmake
add_executable("${target}" ${ARGN})
```

2026-12-06 已在本机备份原安装脚本后，移除这一项额外引用，并用 `cmake --fresh` 重新配置。备份和修复摘要保存在本机忽略目录 `.build/qt-sdk-repair/`；Qt 安装文件不属于 Git 仓库。

当前电脑的 `.build/qt-english` 已使用 Qt 6.11.1 MinGW / GCC 13.1 配置为 Debug，打开了四个可选实验，五个程序均已完成构建和部署。在仓库根目录执行以下命令可继续重编：

```powershell
cmake --build .\.build\qt-english --config Debug --parallel 2
```

这条命令更新所有已启用目标；只编主程序时加 `--target qt_learning_demo`。MinGW/Ninja 的主程序在 `.build/qt-english/qt_learning_demo.exe`，QML 实验在其 `labs/quick/` 子目录。这里的路径是已经配置好的本机 build；新电脑仍需按前面的环境说明选择 Qt Kit。

运行验证：Widgets、Network、SQLite、Threads、QML 窗口均已启动；SQLite 查询返回“1：Qt SQL 入门”，线程运行至 100%。网络请求进入异步等待，公网成功响应尚未确认；其他界面功能未做完整回归。详见[验证记录](../docs/验证记录.md)。

## 学习验收建议

- 每次只引入当前章节的 API；先能解释对象由谁拥有、信号何时发出，再扩展功能。
- 改动后重新构建，并在界面中实际验证。遇到 API 或版本差异时，以所用 Qt 版本的官方类参考为准。
- 进阶检查：模型数据不直接写进视图；网络调用不阻塞 GUI；工作线程不触碰 GUI 对象；SQL 使用绑定参数；自定义绘制可在窗口遮挡/缩放后正确重绘。

## 目录

- `src/`：可直接构建的 Widgets 主练习程序。
- `labs/network/`：异步 HTTP 入门实验。
- `labs/sql/`：SQLite 查询和绑定参数实验。
- `labs/threads/`：QThread + worker-object 实验。
- `labs/quick/`：Qt Quick/QML 入门实验。
- `CMakeLists.txt`：可选模块开关和目标定义。

## 官方参考

- [Qt Documentation](https://doc.qt.io/qt-6/)
- [Qt 6 Getting Started](https://doc.qt.io/qt-6/gettingstarted.html)
- [Qt Licensing](https://www.qt.io/licensing)

