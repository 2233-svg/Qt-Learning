# C++ / Qt 工作实践补充

从仓库根目录运行 `.\tools\build.ps1 -Practice workplace -Configuration Debug` 构建本项目的可视化练习。Visual Studio 生成器默认将程序放在 `.build/numbered/practice-workplace/Debug/Debug/workplace_practice.exe`。

工作台现有 **8 节引导**，按“预测 → 改一处 → 观察 → 独立做原题”推进。[课程设计与原题衔接](workbench/课程设计.md)列出每节目标和对应任务。

这部分接在基础课旁边练，不需要等学完所有语法才开始。目标是把“能运行 Demo”逐步变成“能接手一个小功能、定位失败、证明修复、交付给别人”。建议先做 01、02、06，再按当前项目需要进入其余章节。

课程盘点依据当前源码：现代 C++ 还有 43 份 exercise 保留 Pending；GTest 目前有一个实际 TEST，夹具、参数化等仍待完成；I/O 的 24 份题目没有 main；并发 CTest 仅运行 list，网络无注册联调测试。这是仓库实现状态，不是对你个人掌握程度的判定，也不需要因此跳过已有题目去追更多工具。

## 内容与优先级

| 编号 | 内容 | 本次提供的材料 | 优先级 |
|---|---|---|---|
| [00](docs/00-gap-audit-and-priorities.md) | 现有课程盘点与补充顺序 | 基于仓库证据的缺口、现有入口、验收要求 | 先读 |
| [01](01-debugging-and-triage/README.md) | 缺陷复现、断点、调用栈 | 可控失败与修复版 C++；复现记录模板 | 现在开始 |
| [02](02-regression-tests/README.md) | 边界与回归测试 | 8 个真实解析用例，失败输出和退出码检查 | 现在开始 |
| [03](03-structured-logging/README.md) | 日志、关联 ID、数据边界 | 有界结构化日志 C++ Demo | 开始小项目时 |
| [04](04-retry-and-idempotency/README.md) | 超时、取消、重试、幂等 | 伪时钟与故障注入 C++ Demo，无网络/sleep | 学完函数和接口后 |
| [05](05-sql-and-transactions/README.md) | SQL、事务、索引、迁移与备份 | 标准库 SQLite 实验；向 Qt SQL 迁移任务 | 做持久化前 |
| [06](06-terminal-build-and-link/README.md) | 终端、构建与链接排错 | PowerShell 操作课、构建诊断脚本 | 现在开始 |
| [07](07-qt-workflow/README.md) | Qt 实际开发习惯 | 线程/对象/模型/取消/部署验收任务，复用现有 Qt 项目 | 学 Qt 时 |
| [08](08-collaboration-and-delivery/README.md) | 需求、Review、CI、发布与回滚 | 一次小功能完整流程、交付模板、AI 辅助编码习惯 | 全程穿插 |
| [09](09-linux-and-os/README.md) | Linux、进程、权限与工具链 | 命令用途、系统知识和现有 IPC 练习入口 | C++ 基础稳定后 |

01–04 是已实现、可运行 C++；05 是已实现 Python/SQLite 实验，重点是数据库机制而非 Python 语法；06 是可运行的只读诊断脚本；07–09 是有明确验收任务的工作手册，并未假称新增了完整 Qt GUI、Linux 服务或发布流水线。

## 一次跑起来

需要 C++17 编译器、CMake 3.20+；Windows 推荐已有 VS C++ 工作负载。第 05 节另需 Python 3.9+ 标准库 sqlite3，不下载第三方包。默认 Debug、输出 UTF-8。使用 **PowerShell**；CMD 中先输入 `powershell -NoProfile`。

以下在本模块目录执行：

```powershell
# 配置并构建四个 C++ Demo，运行 CTest，再逐个显示实际输出；SQL 可用时也会运行。
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\Practice.ps1 -Test -Run

# 只重编和运行第 02 节；显示每个输入的接受/拒绝结果。
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\Practice.ps1 -Lesson 02 -Run

# 故意复现第 01 节错误；预期出现 E_RANGE / exit 2，脚本确认这是预期失败。
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\Practice.ps1 -Lesson 01 -Run -Reproduce

# 只运行 SQL 实验；创建临时数据库并自动清理，不接触已有数据库。
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\Practice.ps1 -Lesson 05 -Run
```

不带 -Run 只构建，不显示计算结果；-Test 成功时是测试摘要。-Configuration Release 改配置；以脚本打印的 Build directory 和 Run 路径为准。Windows 脚本使用 VS 生成器，普通 PowerShell 即可调用；IDE 的 out/build 和仓库 .build 是不同缓存，不能混着运行。

第 01 节故意错误用 `vector::at` 产生可捕获异常，不进行未定义行为或系统崩溃。CTest 同时核对预期退出码与关键诊断，预期错误也可以作为“测试通过”的场景，不能把所有非零退出都简单当成测试失败。

手动 CMake 构建：

```powershell
# 从本模块目录配置一套独立构建；默认生成器由环境选择，换编译器需换目录。
cmake -S . -B build -DCMAKE_BUILD_TYPE=Debug
# 构建 Debug；VS 用 --config，Ninja 使用配置时的 CMAKE_BUILD_TYPE。
cmake --build build --config Debug
# 查看自动检查结果；--output-on-failure 只在失败时展开程序输出。
ctest --test-dir build -C Debug --output-on-failure
```

已加入仓库统一 key `workplace`，在仓库根运行 `tools/build.ps1 -Project workplace -Configuration Debug` 可构建并检查。Python 不可用时 CMake 明确不注册 SQL，C++ 检查仍可运行；请看配置消息，不把跳过误当作已经验证 SQL。

## 每次完成留下什么

用 [缺陷记录](templates/bug-report.md) 写一个可复现失败，用 [Review 记录](templates/change-review.md) 说明行为和测试，用 [交付记录](templates/release-checklist.md) 记录产物、数据迁移与回滚。模板是待填写材料，不是已完成工作的声明。实际验证范围见[验证记录](docs/01-validation.md)。

每周选一件现有项目的小任务：先把行为边界写清楚，复现旧问题，修复后跑失败路径，再让另一个目录/新用户环境按 README 构建。这样得到的是可以复查的能力证据，而不只是课程目录数量。
