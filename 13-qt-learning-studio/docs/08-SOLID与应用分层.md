# 第 08 课：SOLID 与应用分层

本课在增加真实模型服务前拆分界面、模型、存储和日志，避免窗口类承担全部职责。

**学习内容**：单一职责、开闭、里氏替换、接口隔离、依赖倒置；策略、工厂、构造注入与 fake。先为 `ModelProvider`、`ConversationStore` 和 `Logger` 定义稳定边界，再由界面协调调用。

**仓库材料**：[`08-cpp-oop-and-solid`](../../08-cpp-oop-and-solid/README.md) 的折扣/支付/收据接口、策略与 fake；[`工程化练习`](../../09-cpp-engineering-and-dependencies/README.md) 的 core 库、alias target 和 package consumer。

**动手与验收**：让同一会话服务可使用 fake provider；替换存储实现时 UI 不改；拒付/网络失败返回可验证的结果类型，而不是在控件回调中吞掉异常。
