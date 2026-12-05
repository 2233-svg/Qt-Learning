# Qt Next Projects

根据 C:\Users\32012\Desktop\QtLearning 的课程、练习和材料设计的三项目实战包。项目围绕边缘设备可观测性、隐私优先的检索增强知识库、可审批的智能体工作流三条前沿路线。

三者合起来覆盖原目录的学习路径。每个项目附有从可运行 MVP 到进阶挑战的步骤；工程都以 Qt 6.5+、C++17 为主线，C++20/23 作为单独进阶，遵守来源目录已有的版本边界。

## 推荐顺序

1. **Edge Observatory**：传感器数据、实时趋势和有界帧解析，练习数据结构、Model/View、异步事件和协议安全。
2. **Local Knowledge Vault**：导入本地资料，BM25 检索并用 SQLite 保存；为本地 LLM/RAG、向量检索留出升级路径。
3. **Agent Workbench**：预览工作流，再显式运行只读诊断；练习任务编排、进程、取消和安全策略。

## 构建

需要 CMake 3.21+、Ninja（可选）、ABI 匹配的 Qt 6.5+ Desktop Kit。基础工程使用 Qt Widgets；Vault 使用 Qt SQL/SQLite。Qt Network 放在进阶联网阶段。

Windows PowerShell：

    .\build-all.ps1 -QtPrefix 'D:/QTforGui/qt/6.11.1/mingw_64' -CxxCompiler 'D:/QTforGui/qt/Tools/mingw1310_64/bin/g++.exe' -NinjaPath 'D:/QTforGui/qt/Tools/Ninja/ninja.exe'

Qt Creator 已配置的 Kit 终端也可直接运行脚本，让 CMake 从该终端发现编译器和 Ninja。更换 Kit 时使用新的 BuildRoot，避免复用不同编译器的缓存。

也可用 Qt Creator 分别打开每个项目目录的 CMakeLists.txt。若 Qt 不在 CMAKE_PREFIX_PATH，传入本机 Kit 路径；不要跨 ABI 混用 Qt 和编译器。构建产物进入本目录的 .build，不会写入来源课程目录。

每个子项目 README 提供独立构建、CTest 和手工验收步骤。项目代码是可运行的起点，不宣称已实现路线图中的全部高级特性。

## 如何练到来源目录的所有知识

[coverage-matrix.md](coverage-matrix.md) 将 00-Git、基础笔记及图片/PDF/DOCX/XMind、C++11–23、算法、文件 I/O、并发、网络、SOLID、工程化、安全、测试、任务管理器和 Qt 路线映射到项目功能和验收任务。知识材料通过 Vault 的文件目录/内容导入成为可检索资料；图片和 Office/PDF 文件保留原格式并由系统程序打开，OCR/解析作为扩展课题。

三个项目共享 C++ 工程实践，但不强求每个项目重复所有知识。以覆盖矩阵中的“项目任务 + 验收”作为全量练习标准。

基础目标是 Qt 6/C++17。C++20/23、modules、fuzz、TSan、部署、GoogleTest 网络依赖等按来源目录说明作为可选实验；不强迫所有工具链支持才能构建。API Key 不写入源码、配置文件或日志。MVP 默认本地运行，不自动上传课程资料。
