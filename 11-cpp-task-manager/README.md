# C++ 任务管理器综合项目

从仓库根目录运行 `.\tools\build.ps1 -Practice tasks -Configuration Debug` 构建本项目的可视化练习。Visual Studio 生成器默认将程序放在 `.build/numbered/practice-tasks/Debug/Debug/tasks_practice.exe`。

工作台现有 **6 节引导**，按“预测 → 改一处 → 观察 → 独立做原题”推进。[课程设计与原题衔接](workbench/课程设计.md)列出每节目标和对应任务。

把算法练习之外的工程能力组合成一个可运行 CLI：`add/list/done/remove`、可配置数据库路径、严格的输入验证、有限文件/行/标题/记录大小、引号安全文本格式、临时文件写入后原子替换、操作日志、错误分类和重启后持久化。数据库行格式为 `id status "quoted title"`；损坏数据会拒绝启动，不静默覆盖。

```powershell
cmake -S . -B build
cmake --build build --config Release
ctest --test-dir build -C Release --output-on-failure
.\build\Release\task_manager.exe --db tasks.db add "复习 RAII"
.\build\Release\task_manager.exe --db tasks.db list
.\build\Release\task_manager.exe --db tasks.db done 1
```

配置优先级：命令行 `--db PATH`，其次环境变量 `TASKS_DB`，最后当前目录 `tasks.db`。日志写到数据库路径后缀 `.log`。完成标准：运行内置自测；手工试空标题、未知 ID、带空格/引号标题、损坏文件、超限文件；检查第二次启动仍能读回状态。

进阶任务：拆成 domain/storage/CLI 三个 target；用 GTest 覆盖每种错误；增加筛选与截止日期；增加版本号和迁移；实现备份恢复；做并发写入锁与崩溃恢复；记录结构化日志并实现 `--help`/退出码约定；在 Windows/Linux CI 上跑 sanitizer。持久化的原子替换不等于断电持久性；要保证掉电后的目录项/数据落盘，还需平台相关 fsync/FlushFileBuffers 及目录同步策略。
