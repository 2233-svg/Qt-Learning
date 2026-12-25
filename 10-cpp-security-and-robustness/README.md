# C++ 安全与健壮性练习

从仓库根目录运行 `.\tools\build.ps1 -Practice robustness -Configuration Debug` 构建本项目的可视化练习。Visual Studio 生成器默认将程序放在 `.build/numbered/practice-robustness/Debug/Debug/robustness_practice.exe`。

工作台现有 **6 节引导**，按“预测 → 改一处 → 观察 → 独立做原题”推进。[课程设计与原题衔接](workbench/课程设计.md)列出每节目标和对应任务。

默认练习是有界长度前缀协议：4 字节网络序长度、最大 1 MiB、拒绝截断/多余字节。解析器在分配 payload 前先验证长度，避免输入控制分配大小。编码器拒绝超长数据。

```powershell
cmake -S . -B build
cmake --build build --config Release
ctest --test-dir build -C Release --output-on-failure
```

知识点：明确不可信输入边界；先验证再分配；整数转换/加法前检查溢出；每个循环和队列有资源上限；区分格式错误、超限和 I/O 错误；错误路径释放资源（RAII）；不要把 C++ struct 内存布局直接发上网络；不要泄露密码、令牌和完整敏感请求到日志。测试空输入、最小/最大、截断、超长、重复字段、非法编码和压力输入。

模糊测试：使用带 libFuzzer 的 Clang 配置 `-DSECURITY_BUILD_FUZZER=ON`，运行 `frame_fuzz corpus/ -max_len=1048580`。Fuzzer 只调用无副作用解析函数；同时启用 ASan/UBSan，保留触发崩溃的 corpus 并把它变成回归测试。MSVC 可使用 `/fsanitize=address`，也可尝试 clang-cl/libFuzzer；工具链支持情况不同。

TLS：若 CMake 找到 OpenSSL，会生成 `verified_tls_client`。它要求证书链校验、系统信任根、主机名验证、SNI，并将最低协议版本设为 TLS 1.2。练习：补连接超时、HTTP 请求/响应解析、错误分类和 RAII socket；用本地测试证书验证错误主机名/未知 CA 一定失败。严禁通过关闭 verify 绕过证书错误。生产应用还要安全保存密钥、定期轮换、检查依赖漏洞，并避免把私钥写进仓库。
