# 05 SQL、事务、索引、迁移与备份

本课还把备份恢复到另一个临时数据库，重新打开并核对 v1 结构和 2 行旧数据；不会覆盖升级后的原实验库。

不只是会写 SELECT。桌面应用要能在失败时不留下半份数据，升级时保留旧资料，慢查询时知道索引有没有帮助。这里用 Python 标准库 sqlite3 直接观察数据库机制，无需安装 SQL 服务或给 Qt 配新 Kit。

```powershell
# 在本模块根目录执行；需 Python 3.9+，自动建立临时数据库并在结束后清理。
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\Practice.ps1 -Lesson 05 -Run
```

依次演示：建 v1 表 → 故意主键重复导致整个事务回滚 → 把包含 SQL 符号的标题作为参数存入 → 使用 backup API 创建迁移前一致快照 → ALTER TABLE 加 status 默认值并更新 user_version → 建索引并查看 EXPLAIN QUERY PLAN → 重新打开数据库 → 检查备份仍为 v1。

预期回滚后行数 1；带 SQL 符号的标题被当普通数据；v2 旧行 status=open；插入样本后行数 1002；备份为 v1 且含 2 行。索引例用 INDEXED BY 明确演示指定索引，实际工作要比较不强制索引的执行计划和基准，不能照抄强制索引来“优化”。

迁移回 [Qt 知识库](../../14-qt-frontier-projects/02-local-knowledge-vault/README.md)：用 QSqlQuery::prepare/bindValue、transaction/commit/rollback 和 PRAGMA user_version 实现相同机制。数据库连接遵守 Qt 线程约束；不要跨线程共用一个连接，也不要直接复制仍活跃写入的数据库文件冒充一致备份。

还需补学：JOIN、唯一约束/外键、NULL、聚合、事务隔离、锁与 busy_timeout、WAL、批量写入、迁移失败回滚、真实数据恢复演练。SQLite 适合本地应用，不能用本实验代替服务端数据库或分布式事务课程。
