# Qt Learning Studio：从零手敲课程

从仓库根目录运行 `.\tools\build.ps1 -Practice studio -Configuration Debug` 构建本项目的可视化练习。Visual Studio 生成器默认将程序放在 `.build/numbered/practice-studio/Debug/Debug/studio_practice.exe`。

工作台有 **15 节**。除窗口、三栏、自绘、发送和资料树小节，还能在「项目实作」看到消息进入会话、取消请求和恢复文件后的实际界面。 [课程设计](workbench/课程设计.md)

这是一个学习工程，不是交付给你直接运行的成品。`src/` 只保留能编译的空窗口骨架和待完成文件；第 01–16 课的完整实现代码按阶段写在 `docs/` 中。请先看设计参考，再逐课阅读、理解并亲手输入，不要把整段代码一次性复制进工程。

## 学习顺序

1. [`docs/00-课程地图与覆盖清单.md`](docs/00-课程地图与覆盖清单.md)：看架构、边界和 16 个阶段。
2. [`docs/代码清单与手敲顺序.md`](docs/代码清单与手敲顺序.md)：看每阶段应输入的完整文件。
3. [`design/README.md`](design/README.md)：先看参考图、token 和自绘规则。
4. [`docs/01-环境与空窗口.md`](docs/01-环境与空窗口.md)：从 `main()`、事件循环和空 `QMainWindow` 开始。
5. [`docs/02-大模型式界面布局.md`](docs/02-大模型式界面布局.md)：先学坐标、布局与绘图，再手写全套静态 UI 控件代码。
6. 从 [`docs/03-信号槽与交互.md`](docs/03-信号槽与交互.md) 继续到 `docs/16`，每课都先看知识点和依赖关系，再手敲该课列出的完整文件。

每一阶段的完整文件内容以对应 Markdown 为准。不要从设计稿反推着在 `.cpp` 里找现成实现；`src/` 下的空文件就是你要逐课补上的位置。

代码统一采用[现代 C++ 写法约定](docs/现代C++写法约定.md)：普通函数使用 `auto function(...) -> ReturnType`，查询按需使用 `[[nodiscard]]`，明确 QObject 父子所有权、值语义和 RAII。主程序仍为 C++17，C++20/23 保持独立选修；`.clang-format` 负责统一排版，你写的注释和学习笔记保留。

## 目标目录

工程按职责拆成展示层、应用层、领域层和基础设施层。下面列出每个课程目录的用途；代码文件先留 TODO，完整内容在对应 Markdown 里。

```text
13-qt-learning-studio/
├── CMakeLists.txt
├── .clang-format                 # C++ 排版约定，不会自动改写函数返回语法
├── README.md
├── .vs/                          # Visual Studio 自动生成的索引/工作区缓存
├── out/build/x64-debug/          # Visual Studio CMake 缓存与构建产物
├── design/                       # 不进入程序的参考设计
│   ├── assets/
│   │   ├── icons/                # 图标比例与线条参考 SVG
│   │   └── tokens.json           # 颜色、间距、圆角、字号和宽度
│   ├── reference/                # 工作台完整 SVG 参考图
│   └── specs/                    # 组件尺寸和绘制/状态说明
├── docs/                         # 01–16 课文；这里是手敲代码的权威版本
├── labs/                         # 与主程序分开的专项练习
│   ├── benchmarks/               # 搜索索引的基准程序
│   ├── modern-cpp/
│   │   ├── cxx17/                # C++17 可直接构建的语言实验
│   │   ├── cxx20/                # C++20 span/ranges 选修实验
│   │   └── cxx23/                # C++23 expected 选修实验
│   └── quick/                    # 可选 Qt Quick/QML 对照前端
├── resources/                    # 最终由 Qt Resource System 打包的资源位置
│   ├── fonts/                    # 有分发授权时才放入的字体
│   ├── i18n/                     # 翻译源文件和生成目录
│   └── icons/                    # 程序运行时图标；设计参考不放这里
├── src/
│   ├── app/                      # QApplication 入口和依赖装配
│   ├── application/
│   │   ├── ports/                # 模型与仓储抽象接口
│   │   ├── tasks/                # 后台索引任务和取消控制
│   │   └── use_cases/            # 发送消息、导出会话等用户目标
│   ├── domain/
│   │   ├── chat/                 # Message、Conversation 等会话规则
│   │   └── study/                # 课程练习和进度状态规则
│   ├── infrastructure/
│   │   ├── ai/                   # fake/HTTP 模型服务适配器
│   │   ├── catalog/              # 课程目录索引与搜索算法
│   │   ├── persistence/          # JSON、SQLite 仓储
│   │   └── security/             # 凭据来源、TLS 和输入限制
│   └── presentation/
│       ├── controllers/          # 页面复杂后协调 UI 与异步结果
│       ├── shell/                # MainWindow 和顶层页面组合
│       ├── theme/                # 颜色、字号、圆角等 C++ token
│       └── widgets/
│           ├── composer/         # 自绘输入卡片；文本编辑器复用 Qt
│           ├── controls/         # 通用自绘按钮等基础控件
│           ├── conversation/    # 自绘消息气泡和消息列表
│           ├── materials/       # 课程树、过滤代理和自绘 delegate
│           └── navigation/      # 自绘侧边导航和会话入口
└── tests/
    ├── integration/              # 文件、数据库、模型适配器集成测试
    ├── security/                 # 损坏输入、限制和凭据脱敏测试
    ├── ui/                       # 鼠标、键盘、焦点和自绘控件测试
    └── unit/                     # 领域对象和用例的快速单元测试
```

`.vs/` 和 `out/` 是 Visual Studio 自动生成目录，不是课程源码，也不需要手工改动。`CMakeUserPresets.json` 是本机忽略文件，保存本机 Qt/MinGW 路径；不要提交或复制到其他电脑。

下面按“谁负责什么”再说明一遍，避免只看目录名猜用途：

| 路径 | 职责 | 你会在什么阶段写它 |
|---|---|---|
| `docs/` | 每课知识解释、完整文件代码、构建步骤和验收标准；代码先看这里 | 从第 01 课开始，按顺序手敲 |
| `design/reference/` | 全窗口矢量设计图，只作视觉参照，不作为程序背景 | 第 02 课对照布局和状态 |
| `design/assets/` | 设计 tokens 和独立 SVG 图标样例，帮助量颜色、大小和线宽 | 第 02–03 课转成自己的绘图代码 |
| `design/assets/icons/` | 单个搜索、书籍、代码、设置和闪光图标的 SVG 参考 | 第 02 课按比例用 QPainter 重画 |
| `design/specs/` | 响应式宽度、自绘状态和 `paintEvent()` 约束 | 写每个自绘控件前先读 |
| `labs/modern-cpp/` | 不改变主程序标准的 C++ 语言实验父目录 | 第 07 课按编译器能力选择标准 |
| `out/` | Visual Studio 生成的 CMake cache、对象文件和 exe | 由构建工具维护，不手工写源码 |
| `src/app/` | 创建 QApplication、装配依赖、启动主窗口 | 第 01 课入口；第 08 课依赖装配 |
| `src/application/` | 编排用户目标并定义服务端口，不创建 QWidget 或执行具体 SQL | 第 08 课起 |
| `src/presentation/shell/` | 组合导航、对话、资料面板；不实现网络或 SQL | 第 02–04 课逐步搭建 |
| `src/presentation/` | 所有窗口、用户输入和绘制代码所在层 | 第 02 课起 |
| `src/presentation/widgets/` | 各页面可复用的视觉控件；外观由你手绘、复杂输入语义复用 Qt | 第 02 课起 |
| `src/presentation/widgets/controls/` | 可复用自绘按钮等基础控件 | 第 02 课 |
| `src/presentation/widgets/navigation/` | 自绘侧栏、鼠标命中和键盘导航 | 第 02–03 课 |
| `src/presentation/widgets/conversation/` | 消息卡片和列表展示；不保存业务状态 | 第 02 课起 |
| `src/presentation/widgets/composer/` | 输入卡片、发送按钮和快捷键；正文编辑使用 Qt 的文本编辑器 | 第 02–03 课 |
| `src/presentation/widgets/materials/` | 目录树、过滤代理和自绘行 delegate | 第 02、04 课 |
| `src/presentation/theme/` | 将设计 token 转成 C++ 颜色、尺寸和字体常量 | 第 02–03 课 |
| `src/presentation/controllers/` | 页面复杂后协调用例、异步结果和控件状态 | 第 08–10 课，早期不强行增加 |
| `src/application/ports/` | 用例依赖的 provider/repository 抽象，不写具体 HTTP/SQL | 第 08 课 |
| `src/application/use_cases/` | 发送消息等用户目标的步骤编排 | 第 08 课 |
| `src/application/tasks/` | 后台索引生命周期、取消和结果派发 | 第 10 课 |
| `src/domain/chat/` | 与界面无关的消息/会话数据和合法状态转换 | 第 05 课 |
| `src/domain/study/` | 练习任务状态和进度规则 | 第 05、11 课 |
| `src/domain/` | 纯业务对象和不变量；不依赖 Qt Widgets、网络或数据库 | 第 05 课起 |
| `src/infrastructure/ai/` | 离线 fake 和具体模型 API provider | 第 08–09 课 |
| `src/infrastructure/catalog/` | 文件索引、搜索算法和课程目录适配 | 第 04、14 课 |
| `src/infrastructure/persistence/` | JSON 导入导出、SQLite schema/事务/仓储 | 第 06、11 课 |
| `src/infrastructure/security/` | 凭据来源、HTTPS/TLS 策略和输入上限 | 第 12 课 |
| `src/infrastructure/` | 将模型 API、文件和数据库等外部系统适配到应用端口 | 第 06、08–12 课 |
| `resources/` | 运行时打包资源；与参考设计 `design/` 分开 | 第 16 课前按需加入 |
| `labs/` | 不改变主程序标准和依赖的单项练习 | 第 07、14、15 课 |
| `tests/unit/` | 不启动 GUI 的领域对象/用例测试 | 第 13 课 |
| `tests/integration/` | 用临时目录、数据库或 mock server 测真实适配器 | 第 06、09、11、13 课 |
| `tests/security/` | 超限输入、损坏文件、TLS 和凭据边界 | 第 12–13 课 |
| `tests/ui/` | 验证绘制控件的点击、键盘、焦点和禁用状态 | 第 13 课 |
| `tests/` | 所有自动化测试的父目录，按测试边界再拆子目录 | 第 13 课 |

尚未开始的 `.h/.cpp` 文件保留 TODO，作为手敲位置；你已经写下的代码和注释继续保留，不会被重新置空。运行后生成的缓存、目标文件和 exe 放在 `out/` 或仓库根 `.build/`，不会进源码层。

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
