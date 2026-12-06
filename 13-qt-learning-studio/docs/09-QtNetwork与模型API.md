# 第 09 课：Qt Network 与模型 API

本课把离线回复替换成可配置的异步 HTTP 客户端，同时让界面在等待网络时继续响应。

**学习内容**：`QNetworkAccessManager`、`QNetworkReply`、HTTP 状态、JSON 编解码、超时、取消、错误分类、增量响应和 provider adapter。API 地址与认证方式保持可配置，令牌不写进源码或日志。

**仓库材料**：[`07-cpp-networking-practice`](../../07-cpp-networking-practice/README.md) 的 DNS、TCP/UDP、分帧、短读短写、可靠性和 TLS；[`Qt Network 实验`](../../12-qt-cpp-learning/README.md)；安全章节的 TLS 验证要求。

**动手与验收**：先请求本地 mock HTTP 服务，再连接兼容的模型接口；分别显示 HTTP 错误、超时、无效 JSON 和取消；检查慢请求期间窗口可拖动、输入与停止按钮可响应。
