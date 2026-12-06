# 第 15 课：Qt Quick 与 QML

本课把现有 Widgets 界面和 Qt Quick 做对照，让两种 UI 复用同一会话与领域服务。

**学习内容**：QML 声明式对象树、属性绑定、信号、C++ QObject 暴露、上下文/注册方式、模块依赖和可选 target。业务状态留在 C++ 层，QML 负责呈现和交互。

**仓库材料**：[`12-qt-cpp-learning/labs/quick`](../../12-qt-cpp-learning/labs/quick/) 的 `Main.qml`、C++ 入口和 CMakeLists；C++/QML 集成官方文档路线。

**动手与验收**：先调整现有 QML lab，再暴露只读会话模型和发送动作；网络/数据库服务保持可复用；缺少 Quick/Qml 模块时，Widgets 主工程仍可独立构建。
