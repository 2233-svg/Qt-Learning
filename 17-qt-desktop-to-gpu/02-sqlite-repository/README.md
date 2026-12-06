# 02 · SQLite 仓储、事务与版本迁移

先学本地存储，再做网络。这样下一节的接口只需要调用仓储，不必在 HTTP 回调里同时设计 SQL。

```powershell
.\17-qt-desktop-to-gpu\tools\Practice.ps1 -Lesson 02 -Run
.\17-qt-desktop-to-gpu\tools\Practice.ps1 -Lesson 02 -Test
```

第一条重编并打印迁移版本、重复请求的 ID、回滚前后数量、重开后的 2 条记录；第二条把这些断言交给 CTest。临时 SQLite 文件建在 exe 所在的忽略构建目录里，连接关闭后自动删除，不读取你的私人数据库。

## 已有代码

`main.cpp` 先造一份真正的 v1 数据库，再由 `store.cpp` 升级到 v2：增加 done 列和索引，旧行继续保留。绑定参数处理含引号的标题；批量插入后面遇到非法行时，事务析构回滚前面的合法行。

request_key 有 UNIQUE 约束。相同 key、相同标题返回原 ID；同 key 不同标题报 E_KEY_CONFLICT。这为下一节的“重试不重复创建”打基础。数据库连接只能在创建它的线程使用；每个仓储用独立连接名，释放 query/连接句柄后再 removeDatabase。

## 你来做

| 次序 | 任务 | 验收 |
|---|---|---|
| 1 | 添加按 ID 更新 done 的绑定参数接口 | ID 不存在时返回明确结果，合法更新能重新读回 |
| 2 | 添加 v3：updated_at，兼容 v1、v2 升级 | 两种旧库升级都保留原数据，再次启动不重复迁移 |
| 3 | 在 done=? ORDER BY id 查询上看 EXPLAIN QUERY PLAN | 写出有索引/无索引的计划差异，说明何时仍会扫表 |
| 4 | 接到 01：从库加载、保存成功再更新模型 | 指定构建目录内的文件库，重开应用记录仍存在 |
| 5 | 验证备份恢复与写入失败 | 恢复到新库能核对数量；只读/无效目录时报错，界面恢复可操作 |

一致备份别直接复制仍在写入的数据库文件；先回看[第 16 模块 SQL 实验](../../16-workplace-cpp-practice/05-sql-and-transactions/README.md)。当前课只实现创建与列表，编辑/删除和 GUI 持久化仍由你完成。

下一节把同一 TaskStore 用在真实回环 HTTP 服务中。回到[总路线](../README.md)。
