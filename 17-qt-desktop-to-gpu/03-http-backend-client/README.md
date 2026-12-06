# 03 · 真实 HTTP 后端与 Qt 异步客户端

这节同时看服务端和客户端：服务端监听回环地址，通过第 02 节的 TaskStore 保存任务；Qt 客户端发真实 HTTP 请求。没有访问公网 API，也不需要密钥。

```powershell
.\17-qt-desktop-to-gpu\tools\Practice.ps1 -Lesson 03 -Run
.\17-qt-desktop-to-gpu\tools\Practice.ps1 -Lesson 03 -Test
```

第一条启动临时端口服务并执行请求，打印状态码、JSON 和实际记录数量，完成后退出。第二条进行同样的自动检查。覆盖成功、幂等重试、冲突、非法标题、未知路径/方法、重复长度头、超大长度和真实分段发送。

## 两个终端手动试

终端 A，在仓库根目录运行：

```powershell
.\17-qt-desktop-to-gpu\tools\Practice.ps1 -Lesson 03 -Server
```

会停在 `http://127.0.0.1:8765` 等待请求，这是服务正在工作；Ctrl+C 结束。此模式使用内存 SQLite，退出后任务消失。端口占用时明确报 listen failed。

终端 B，下面几条依次执行：

```powershell
Invoke-RestMethod http://127.0.0.1:8765/health
$headers = @{ 'Idempotency-Key' = 'manual-1' }
$body = [Text.Encoding]::UTF8.GetBytes('{"title":"手动创建任务"}')
Invoke-RestMethod http://127.0.0.1:8765/api/tasks -Method Post -Headers $headers -ContentType 'application/json; charset=utf-8' -Body $body
Invoke-RestMethod http://127.0.0.1:8765/api/tasks -Method Post -Headers $headers -ContentType 'application/json; charset=utf-8' -Body $body
Invoke-RestMethod http://127.0.0.1:8765/api/tasks
```

| 命令 | 含义和输出 |
|---|---|
| GET health | 应返回 status=ok |
| 两个赋值 | 准备重试用的请求键和 UTF-8 JSON 字节，成功时没有输出 |
| 第一次 POST | 创建任务，返回 id/title |
| 第二次 POST | 同键同标题重试，返回相同 id，不新增一行 |
| 最后 GET | 列表只包含一条刚创建的记录 |

## 代码边界

`http_server.cpp` 用 QTcpServer 实现一个有界的 HTTP/1.1 子集：只收一条请求就关闭连接，要求 Host，POST 要求 Content-Length；不支持 chunked、pipelining、TLS。头 8KiB、正文 4KiB、连接上限 16、读取 deadline 4s。写回复后给 2s 关闭期限。这是本地协议实验，后端岗位继续使用成熟服务器框架学习完整 HTTP/TLS。

`main.cpp` 的网络 I/O 是异步的；为顺序验收，测试函数用了有超时的局部事件循环。GUI 集成时改用 finished/errorOccurred 信号驱动状态，避免把测试等待方式放进按钮槽。

## 你来做

1. 客户端加取消与总超时，区分“用户取消”“连接失败”“HTTP 4xx/5xx”。验收：关闭窗口不会留下悬挂回调。
2. 接到 01 的工作台，显示加载/成功/失败，重复点击不会重入。验收：网络失败后按钮恢复，重试复用同一幂等键。
3. 新增分页和严格 JSON 字段校验。验收：非法 limit、空键、坏 JSON 都有稳定错误码。
4. 服务改用构建目录内的文件库，并补“提交已成功但响应没收到”的重试实验。验收：断开后重试仍只有一条记录。
5. 把 1000 条上限改为事务内的准入检查，允许达到上限后的已有幂等请求仍返回旧记录；增加边界检查。

接下来专门练输入拒绝与边界，而不是继续堆接口。回到[总路线](../README.md)。
