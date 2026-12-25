# 03 · Agent Workbench：可审批的智能体工作流台

从仓库根目录运行 `.\tools\build.ps1 -Practice agent -Configuration Debug` 构建本项目的可视化练习。Visual Studio 生成器默认将程序放在 `.build/numbered/practice-agent/Debug/Debug/agent_practice.exe`。

工作台现有 **6 节引导**，按“预测 → 改一处 → 观察 → 独立做原题”推进。[课程设计与原题衔接](workbench/课程设计.md)列出每节目标和对应任务。

为本地开发工具、模型调用和自动化任务提供可查看、可取消、可审计的控制台。MVP 用 DAG 展示计划，仅执行两条固定只读诊断命令；不把用户输入拼成 shell 命令，也不自动调用外部模型。后续逐步增加显式批准的工具插件。

## MVP 功能

- Qt Widgets 展示 DAG 计划；校验重复 ID、缺失依赖和循环。
- 同一层按优先级和 ID 确定性拓扑排序。
- 用户点击后才运行 cmake --version 和 git status --short，参数独立传给 QProcess。
- 选择工作目录；异步显示结果；取消中止当前进程。
- 审计写入 Qt 用户数据目录，只记固定 action ID、时间、退出码。
- 计划器有独立自动测试。

## 构建和运行

    cd C:\path\to\Qt-Learning
    .\tools\build.ps1 -Project agent-workbench -Configuration Debug

Qt Kit 路径统一配置在仓库根目录的 `tools/qt-toolchain.json`；Qt Creator 可打开本项目的 CMakeLists.txt。

## 练习阶段

- Stage 1：用 variant 表达动作；加入 task ID、状态转换、优先级队列和图；测试空图、断连、自环、多节点环、未知依赖。
- Stage 2：版本化 JSON 工作流，限制数量/深度/字符串，QSaveFile 原子替换；损坏配置安全失败。
- Stage 3：ProcessRunner、Clock、AuditStore 抽接口并注入 fake；增加超时、取消、重试及进程收尾。
- Stage 4：可选模型规划器只建议结构化调用；本地策略校验 allowlist、工作目录边界、参数上限和审批状态。有副作用动作先展示预览与 diff，用户确认后执行。
- Stage 5：模型 TLS、系统凭据、SSE、失败分类、速率/令牌上限；日志不写私密 prompt。
- Stage 6：SQLite 事务保存任务/会话，支持恢复、迁移、导入导出；增加 QML 工作流画布并复用领域层。
- Stage 7：故障注入、GoogleTest fixture/参数化、fuzz、ASan/TSan、CI、性能和部署报告。

验收：循环依赖不会启动；默认只运行登记的只读动作；取消后能再次运行；审计不含凭据；状态可从日志解释。
