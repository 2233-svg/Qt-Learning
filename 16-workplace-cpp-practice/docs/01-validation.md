# 01 验证记录与边界

日期：2026-12-06。实测环境：Windows x64、Visual Studio 18 2026 生成器、MSVC 19.51、CMake 4.4.3、Windows PowerShell 5.1、Python 3.14.6/SQLite 3.50.4。

| 检查 | 结果 |
|---|---|
| 四个 C++ 目标 Debug 与 CTest | 通过；包含正常/空输入、可控异常、未知参数、8 个解析用例、日志和重试检查 |
| Python/SQLite 实验 | 通过事务回滚、绑定参数、迁移、查询计划、重开、备份和恢复；临时目录清理成功 |
| 全部适用 CTest | Debug 15/15 PASS、Release 15/15 PASS；SQL 恢复步骤更新后在两配置各单独补验通过 |
| Practice.ps1 -Test -Run | 构建检查后逐一打印全部五项实验的实际输出，成功结束 |
| 第 01 节 -Reproduce | 原程序稳定打印 E_RANGE 并退出 2；脚本确认预期错误，没有真的触发越界未定义行为 |
| Diagnose-Build.ps1 | 成功显示源码/生成器/编译器/配置和 exe 时间/摘要；执行前后 CMakeCache SHA256 相同 |
| Python 缺失配置分支 | 禁用 Python 查找后只注册 14 个 C++ 检查、python 路径为空；该分支只做配置/注册检查，未额外重复编译 |
| Python -O | SQL 检查仍通过；自检没有依赖会被优化模式删除的 assert |
| 仓库 tools/build.ps1 -Jobs 4 | 12 个默认项目全部 PASS，包括前一模块 architecture 和现代 C++ 45 项检查 |

CLI 负面场景同时检查退出码和关键诊断，不只设置 WILL_FAIL。重试实验用伪时钟和固定抖动，不等待真实时间、不访问服务器。日志检查真实验证未输出示例令牌/正文并正确转义换行。

SQL 使用 SQLite backup API 建一致快照，再恢复到另一个临时数据库并重开核对旧版本和记录。数据库连接显式关闭；Python 连接上下文管理的是事务，不会自动替代 close。数据库与生成物在仓库忽略的 .build 下，实验目录成功后清理。

07 Qt 工作流、08 Review/发布、09 Linux/系统是需学员操作的手册和验收任务，本次未声称执行了完整 GUI、Linux 构建、线上发布、远端 CI 或真实故障恢复。现有 GTest/I/O/现代 C++ 答案没有被本次补充改写。

自动构建通过仅说明当前已实现的检查通过；并发项目仍主要检查 list，网络仍未自动做 client/server 联调，可选 Qt/GTest/sanitizer 需单独按对应课程验证。
