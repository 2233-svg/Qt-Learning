# Qt Learning Studio：从零手敲课程

这是一个学习工程，不是交付给你直接运行的成品。`src/` 只保留能编译的空窗口骨架和待完成文件；第 01–16 课的完整实现代码按阶段写在 `docs/` 中。请先看设计参考，再逐课阅读、理解并亲手输入，不要把整段代码一次性复制进工程。

## 学习顺序

1. [`docs/00-课程地图与覆盖清单.md`](docs/00-课程地图与覆盖清单.md)：看架构、边界和 16 个阶段。
2. [`docs/代码清单与手敲顺序.md`](docs/代码清单与手敲顺序.md)：看每阶段应输入的完整文件。
3. [`design/README.md`](design/README.md)：先看参考图、token 和自绘规则。
4. [`docs/01-环境与空窗口.md`](docs/01-环境与空窗口.md)：从 `main()`、事件循环和空 `QMainWindow` 开始。
5. [`docs/02-大模型式界面布局.md`](docs/02-大模型式界面布局.md)：先学坐标、布局与绘图，再手写全套静态 UI 控件代码。
6. 从 [`docs/03-信号槽与交互.md`](docs/03-信号槽与交互.md) 继续到 `docs/16`，每课都先看知识点和依赖关系，再手敲该课列出的完整文件。

每一阶段的完整文件内容以对应 Markdown 为准。不要从设计稿反推着在 `.cpp` 里找现成实现；`src/` 下的空文件就是你要逐课补上的位置。

## 目标目录

工程按职责拆成展示层、应用层、领域层和基础设施层。展示层的可见控件放在 `src/presentation/widgets/` 并由你手绘；领域逻辑不依赖 Qt Widgets，网络和存储作为可替换适配器逐步加入。测试、设计参考和运行时资源也各自独立。

```text
src/
├── app/                         # QApplication 与进程入口
├── presentation/
│   ├── shell/                   # 主窗口和页面组合
│   ├── widgets/                 # 你手写的自绘控件
│   └── theme/                   # 颜色、间距、字体等设计 token
├── application/
│   ├── ports/                   # UI/网络/存储之间的抽象接口
│   └── use_cases/               # 发送消息、创建会话等应用用例
├── domain/                      # 消息、会话等纯业务对象
└── infrastructure/              # 网络、文件、数据库适配器
```

## 环境与构建

需要 Qt 6.5+ Widgets、CMake 3.21+ 和 ABI 匹配的 C++ 编译器。Windows 上 Qt MinGW 必须配同一套 MinGW；Qt MSVC 必须配 MSVC。若 Qt Creator 已识别正确 Kit，直接打开本目录的 `CMakeLists.txt`。本机 Visual Studio/Qt MinGW 预设放在被 Git 忽略的 `CMakeUserPresets.json`，选择 `qt-mingw-debug` 可编译空窗口；该文件包含本机路径，不随项目分发。

仓库根目录命令行构建示例：

```powershell
cmake -S .\13-qt-learning-studio -B .\.build\studio -DCMAKE_PREFIX_PATH="$env:QT_CMAKE_PREFIX"
cmake --build .\.build\studio --config Debug
```

## 学习约定

- 代码正文放在 Markdown，C++ 实现不会预先填进 `src/`。
- 每课先解释为什么存在这个类，再手写声明、实现和调用关系。
- 自绘只负责外观与输入命中；复杂输入法、文本编辑、目录模型等由合适的 Qt 基类托管。
- 设计图是参考，不是背景图片。窗口每个区域都要由布局和控件真实组成。
- 在应用层、领域层、基础设施层逐步形成之前，先完成一个小且可解释的离线界面。
