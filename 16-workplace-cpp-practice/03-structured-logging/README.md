# 03 能用于排错的日志

一个请求贯穿 received、started、retry、completed，应该能用同一个 request_id 串起来。结构化字段比拼一大段不固定的自然语言更便于筛选；但写得多不等于有用。

```powershell
# 在本模块根目录编译并运行，打印 3 行 JSON 记录，关联 ID 均为 req-007。
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\Practice.ps1 -Lesson 03 -Run
```

日志容量为 3，写入 4 条后保留最近 3 条，dropped=1。允许字段是 request_id、event、error_code 和 elapsed_ms；令牌和私密正文不输出。换行、引号、反斜杠和控制字符经转义，防止一条记录变成伪造的多行日志。

输入为受控 UTF-8 字符串，生产系统还要验证外部编码并使用可靠 JSON 库。本例只在内存中运行，未实现线程安全、磁盘轮转、时间戳和远端采集。

工作练习：为一次文件导入记录事件名、错误码、耗时、输入大小和结果数量；不要只打印“失败了”。用 steady_clock 测耗时，用 UTC 系统时间表示事件时间；避免拿会被校时调整的墙上时钟计算超时。再限制日志大小/保留周期并记录丢弃数，避免故障时日志先写满磁盘。
