# Qt Next Projects

根据 Qt-Learning 的课程、练习和材料设计的 Qt 项目实战包，包含边缘设备可观测性、隐私优先的检索增强知识库、可审批的智能体工作流和商品价格监控。

项目附有从可运行 MVP 到进阶挑战的步骤；工程以 Qt 6.5+、C++17 为主线，C++20/23 作为单独进阶。

## 推荐顺序

1. **Edge Observatory**：传感器数据、实时趋势和有界帧解析，练习数据结构、Model/View、异步事件和协议安全。
2. **Local Knowledge Vault**：导入本地资料，BM25 检索并用 SQLite 保存；为本地 LLM/RAG、向量检索留出升级路径。
3. **Agent Workbench**：预览工作流，再显式运行只读诊断；练习任务编排、进程、取消和安全策略。
4. **Price Monitor**：粘贴京东、淘宝、天猫或抖音链接，按比价组叠加价格曲线并设置阈值通知。

## 构建

需要 CMake 3.21+、Ninja（可选）、ABI 匹配的 Qt 6.5+ Desktop Kit。项目分别使用 Qt Widgets、Qt SQL/SQLite 和 Qt Network。

Windows PowerShell：先按仓库根目录 README 的说明设置 `tools/qt-toolchain.json` 中的 `qtPrefix`，然后运行：

    .\build-all.ps1 -Configuration Debug

此脚本调用仓库根目录的统一 CMake 构建器，自动选择本机 MSVC 生成器并为每个项目使用独立构建缓存。也可用 Qt Creator 单独打开项目目录中的 `CMakeLists.txt`。

每个子项目 README 提供独立构建、CTest 和手工验收步骤。项目代码是可运行的起点，不宣称已实现路线图中的全部高级特性。

## 如何练到来源目录的所有知识

[coverage-matrix.md](coverage-matrix.md) 将 00-Git、基础笔记及图片/PDF/DOCX/XMind、C++11–23、算法、文件 I/O、并发、网络、SOLID、工程化、安全、测试、任务管理器和 Qt 路线映射到项目功能和验收任务。知识材料通过 Vault 的文件目录/内容导入成为可检索资料；图片和 Office/PDF 文件保留原格式并由系统程序打开，OCR/解析作为扩展课题。

这些项目共享 C++ 工程实践，但不强求每个项目重复所有知识。以覆盖矩阵中的“项目任务 + 验收”作为全量练习标准。

基础目标是 Qt 6/C++17。C++20/23、modules、fuzz、TSan、部署、GoogleTest 网络依赖等按来源目录说明作为可选实验；不强迫所有工具链支持才能构建。API Key 不写入源码、配置文件或日志。MVP 默认本地运行，不自动上传课程资料。
