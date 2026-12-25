# C++ 网络通讯练习：从入门到进阶

从仓库根目录运行 `.\tools\build.ps1 -Practice networking -Configuration Debug` 构建本项目的可视化练习。Visual Studio 生成器默认将程序放在 `.build/numbered/practice-networking/Debug/Debug/networking_practice.exe`。

工作台现有 **7 节引导**，按“预测 → 改一处 → 观察 → 独立做原题”推进。[课程设计与原题衔接](workbench/课程设计.md)列出每节目标和对应任务。

一套可在 Windows（Winsock）和 Linux/macOS（BSD sockets）上编译的 C++17 socket 练习。先运行示例，再按每节的任务改造；网络编程的核心是理解字节流、连接生命周期、错误处理和并发，而不是只记 API。

## 环境与构建

需要 CMake 3.16+ 和 C++17 编译器（Windows 可用 Visual Studio 2022 的 x64 Native Tools，或 MinGW-w64；Linux 可用 GCC/Clang）。项目只依赖系统 socket API 和标准库。

Windows PowerShell：

```powershell
cd .
cmake -S . -B build -A x64
cmake --build build --config Release
```

如果使用 MinGW，把配置命令改为 `cmake -S . -B build -G "MinGW Makefiles"`，然后 `cmake --build build`。

Linux/macOS：

```sh
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build -j
```

程序在 `build/Release/`（Visual Studio）或 `build/`（单配置生成器）中。先开一个终端运行服务端，再在另一个终端运行客户端。Windows 本机测试如被防火墙询问，允许本机专用网络访问即可。

## 课程与示例

| 阶段 | 示例 | 学到什么 | 动手练习 |
|---|---|---|---|
| 0 入门 | `dns_lookup` | DNS、IPv4/IPv6、地址解析、`getaddrinfo` 生命周期 | 增加端口参数；区分连接失败和 DNS 失败 |
| 1 TCP | `tcp_echo_server/client` | socket、bind、listen、accept、connect、send/recv、半关闭与断开 | 让客户端支持多行；增加连接/断开日志 |
| 2 UDP | `udp_echo_server/client` | 无连接数据报、地址、丢包/乱序/重复可能性 | 加序号和往返时间；模拟丢包后重试 |
| 3 应用层协议 | `framed_tcp_server/client` | TCP 是字节流；长度前缀、网络字节序、短读/短写、帧大小上限 | 加消息类型和版本；验证截断帧与超大帧 |
| 4 并发 | `threaded_tcp_server` | 每连接一个线程的直观模型 | 限制最大连接数；比较线程池与每连接线程 |
| 5 可靠服务 | 基于前面项目扩展 | 超时、心跳、背压、优雅关闭、日志、资源上限 | 做一个支持并发的聊天服务端与客户端 |
| 6 高性能 | 自行实现 | `select`/`poll`，Linux `epoll`，Windows IOCP/Overlapped I/O | 用同一协议写事件驱动版本，压测连接数和延迟 |
| 7 工程化 | 自行实现 | TLS、HTTP、序列化、认证、限流、监控、部署 | 给协议加 TLS（OpenSSL），或用 Asio/Boost.Asio 重写 |

## 运行示例

在项目目录下启动服务端：

```powershell
.\build\Release\tcp_echo_server.exe 9000
```

另开终端连接：

```powershell
.\build\Release\tcp_echo_client.exe 127.0.0.1 9000
```

UDP 使用 `udp_echo_server.exe 9001` 与 `udp_echo_client.exe 127.0.0.1 9001`。分帧 TCP 使用 `framed_tcp_server.exe 9002` 和 `framed_tcp_client.exe 127.0.0.1 9002`。并发 TCP 使用 `threaded_tcp_server.exe 9003`，可启动多个客户端测试。每个服务端按 Ctrl+C 停止。

## 关键概念

- IP 负责寻址与路由，TCP 提供有序可靠的字节流，UDP 提供数据报；TCP 不保留应用写入时的消息边界。
- `send`/`recv` 可能只处理部分数据。`net.hpp` 的 `send_all` 和 `recv_exact` 展示如何循环处理；实际协议还必须处理超时、取消和错误分类。
- TCP 端口号是传输层端点的一部分。网络字节序为大端；多字节字段在线路上应明确编码，不能直接发送带填充的 C++ struct。
- 示例为教学代码：没有 TLS、身份验证、速率限制、超时策略和完整优雅关闭；`threaded_tcp_server` 的 detached 线程无连接数量上限，不应直接部署到公网。

## 建议的进阶顺序

1. 先画出一次 TCP 建连和关闭的状态变化，再用 Wireshark 观察 SYN、ACK、数据和 FIN。
2. 将 echo 协议改成长度前缀帧，加入最大帧长度、消息类型、版本号和错误码。
3. 加 socket 读写超时、空闲连接回收、优雅关闭、结构化日志和配置文件。
4. 做线程池，再写 `select`/`poll` 事件循环；在 Linux 练 `epoll`，在 Windows 练 IOCP。
5. 用 OpenSSL 给协议加 TLS；练证书验证、超时、密钥与错误处理。
6. 写压力测试客户端，观察吞吐、P50/P95/P99 延迟、CPU 与内存；每次优化都先测量。
7. 阅读 TCP/IP 协议栈和 RFC：RFC 9293（TCP）、RFC 768（UDP）、RFC 791（IPv4）、RFC 8200（IPv6）。

## 代码目录

- `include/net.hpp`：跨平台 socket 最小公共层。
- `src/`：每个阶段独立的服务端/客户端程序。
- `CMakeLists.txt`：一次构建所有练习目标。
