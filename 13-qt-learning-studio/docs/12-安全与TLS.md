# 第 12 课：安全与 TLS

本课把输入长度、解析边界、凭据和网络身份验证纳入设计，确保失败输入不会导致失控分配或泄露密钥。

**学习内容**：先验证再分配、整数溢出检查、帧/队列/文件上限、错误分类、RAII、安全日志、证书链和主机名验证、SNI、fuzz 与 sanitizer。

**仓库材料**：[`10-cpp-security-and-robustness`](../../10-cpp-security-and-robustness/README.md) 的 length-prefix parser、security tests、libFuzzer 与 verified TLS client；网络课程中的 TLS/认证练习。

**动手与验收**：对截断帧和超长输入做回归测试；错误主机名和未知 CA 必须失败；令牌不进入日志、提交或异常文本；任何尺寸上限都要有边界测试。
