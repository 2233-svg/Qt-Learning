# 来源课程全量覆盖矩阵

覆盖来源为当前 Qt-Learning 仓库的学习目录及根级课程/工具文档。“覆盖”表示有项目练习、材料入口或明确升级任务；不表示各 MVP 已完成全部进阶功能。

| 来源内容 | 项目落点 | 可检查的练习/验收 |
|---|---|---|
| 商品链接和价格监控 | Price Monitor：平台链接解析、异步页面读取、SQLite 价格历史、定时任务和目标价通知 | 测试京东/淘宝/抖音链接识别、短链跳转、公开价格字段解析和历史记录；各平台 API 适配器作为后续阶段 |
| 00-Git：状态、差异、提交、分支、冲突、rebase、stash、reflog、bisect、worktree、子模块、hooks | 各项目功能分支和并行 worktree 开发 | 只在来源项目隔离沙盒练 reset/clean；完成一次冲突解决、标签发布、回退和 bisect |
| 01 基础笔记：Day1–Day11、C/C++ 补充、类/对象/多态、生命周期、指针、容器、算法、文件与异常 | 领域层、接口、模型、服务；Vault 索引原件 | 说明类型/所有权/错误接口；RAII 管文件/数据库/进程；避免悬空视图；接口注入 fake；回看基础 Demo 矩阵及原始图/PDF/DOCX/XMind |
| 02 C++11/14/17 | Qt C++17 主线：智能指针、移动、lambda、enum class、constexpr、结构化绑定、optional/variant、filesystem、string_view、if constexpr | 核心测试覆盖空值、移动和失败状态；对照现代特性逐题练习，避免为炫语法引入不必要抽象 |
| 02 C++20/23 | MVP 保持 C++17；Edge 流水线与 Agent 执行器有独立进阶目标 | 独立 target 验证 ranges、concepts、jthread/stop_token、expected；选做 coroutine、modules、format/print、mdspan、consteval、显式对象参数和分支提示 |
| 03 数据结构与算法 | Edge 滑动窗口/统计；Vault BM25、倒排表/Trie/Top-K；Agent 图、拓扑排序、优先队列 | 比较排序/哈希/树/堆复杂度；覆盖空图、断连图、环、重复、极值和无结果；小数据暴力对拍 |
| 04 GoogleTest | 各项目 core 均有 CTest 单元测试入口 | 迁移断言、fixture、参数化、异常/trace；增加失败注入和回归用例；可选链接 GoogleTest |
| 05 文件 I/O 24 题及 CSV/编码/二进制/同步/恶意输入素材 | Vault 遍历、UTF-8/大小限额、SQLite、上下文原子导出；Agent 结构化审计 | 在 sandbox 副本验证 CR/LF、BOM、非法 UTF-8、坏 CSV、大文件和同步样本；处理短读、路径、超限与损坏 |
| 06 线程与进程 | Edge 事件流；Vault 增量扫描 worker/取消；Agent 异步 QProcess/超时/取消 | GUI 保持响应；不 detach；验证取消、超时、进程启动失败和收尾；对照线程池、条件变量、future、jthread |
| 07 网络 | Edge 有界帧与实时传输扩展；Vault 本地/兼容 Chat API、DNS/HTTP/SSE；Agent 模型/工具边界 | TCP 字节流分帧、UDP 发现、短读写、超时、背压；恶意帧测试；TLS 开启证书链与主机名验证 |
| 08 OOP/SOLID | Provider、DocumentStore、WorkflowAction 使用可替换边界 | 对模型、索引、时钟、运行器注入 fake；验证 SRP/OCP/LSP/ISP/DIP，优先组合 |
| 09 CMake/依赖/性能 | 每项目独立 target、CTest、可复现 Kit 参数；根级构建脚本 | 增加 install/export/find_package、vcpkg、CI、clang-tidy、sanitizer、benchmark；比较吞吐与 p50/p95 并记录环境 |
| 10 安全与健壮性 | Edge 帧长/数值限制；Vault 导入边界与密钥；Agent 固定动作 allowlist、禁止 shell 拼接 | fuzz 帧/文档/工作流解析；测试整数边界、路径穿越、命令注入、循环图；密钥不入日志 |
| 11 CLI 任务管理器 | Agent 工作流状态/ID/失败重试；Vault 持久化/配置；Edge 事件历史 | 配置优先级、退出码、格式版本、原子备份/恢复、损坏数据拒绝及重启恢复 |
| 12 Qt：Widgets、信号槽、绘制、Network、SQL、QThread、QML | 项目使用 Widgets/Model-View；Vault 和 Price Monitor 使用 SQLite；Edge 仪表盘 | 长任务移出 GUI；SQL 参数绑定/事务；复用领域层做 QML 前端；资源/翻译/干净部署 |
| 13 QtLearningStudio | Vault 成为真实课程资料索引；项目作为 Studio 实战课程 | 展示完整资料树，按 13 文档 01–16 课程验收，将测试/构建报告汇总进最终工作台 |
| 工具指南、迁移说明、验证记录、README/CONTRIBUTING、tools/common/.github | Qt Kit、CMake、PowerShell、Git、CI、UTF-8、跨平台配置 | 干净 build、无旧绝对路径、UTF-8 检查、新电脑 Kit 验收、README/许可证/发布说明 |
| 原始媒体和样例 | Vault 登记文件元数据；支持文本搜索和原文件外部打开 | PDF/DOCX/图片逐项核对及打开；OCR/版面/图表解析为选修，不把二进制当 UTF-8 |

## 学习验收顺序

先通过各项目 core test，再完成 Stage 1；每阶段合并前跑 CTest。之后把来源 05 的输入素材复制进临时 sandbox 做故障注入。最后做 C++20/23、QML、TLS、CI、部署和性能报告。

复习入口仍是来源仓库 README、C++必备知识点与掌握清单、学习内容缺口与建议路线，以及 13-qt-learning-studio/docs/00 课程地图。Vault 用于定位和检索原件，不取代原件图解与题目。
