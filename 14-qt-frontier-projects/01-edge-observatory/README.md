# 01 · Edge Observatory：边缘设备实时观测台

从仓库根目录运行 `.\tools\build.ps1 -Practice edge -Configuration Debug` 构建本项目的可视化练习。Visual Studio 生成器默认将程序放在 `.build/numbered/practice-edge/Debug/Debug/edge_practice.exe`。

工作台现有 **6 节引导**，按“预测 → 改一处 → 观察 → 独立做原题”推进。[课程设计与原题衔接](workbench/课程设计.md)列出每节目标和对应任务。

把智能家居、机器人或边缘设备的传感器数据汇成可解释的实时状态台。第一阶段用本地模拟数据模拟噪声、设备离线和突发异常；之后可接入 MQTT/HTTP/TCP 网关。重点是协议、可观测性与安全数据处理，不要求真实硬件。

## MVP 功能

- Qt Widgets + Model/View：传感器读数表格与最近读数趋势。
- 本地传感器流，异常尖峰标红。
- 四字节网络序长度前缀解码器，拒绝超长帧并处理拆包/粘包。
- core 测试涵盖分包、合包、空输入、非法长度和异常读数。
- C++17、CMake、CTest 工程。

## 构建和运行

    cd C:\path\to\Qt-Learning
    .\tools\build.ps1 -Project edge-observatory -Configuration Debug

Qt Kit 路径统一配置在仓库根目录的 `tools/qt-toolchain.json`；Qt Creator 可打开本目录的 CMakeLists.txt。

## 练习阶段

- Stage 1：表格拆成多设备 Model；加入 ID、单位、时间戳、离线状态；测试空数据和极值。
- Stage 2：rolling median/MAD 异常检测；用 vector、deque、unordered_map、priority_queue 对照吞吐与延迟并解释复杂度。
- Stage 3：添加 QTcpServer 或 Qt Network 接收器、协议版本、心跳、超时和背压。用 localhost 双进程测试，不假设一次 read 就是一帧。
- Stage 4：采集移到可取消 worker；只在 GUI 线程更新模型。增加 SQLite 历史、事务、迁移和损坏恢复。
- Stage 5：TLS 证书/主机名验证和设备信任边界；对解码器做模糊测试，把崩溃样本变回归测试。
- Stage 6：增加 Qt Quick 仪表盘并复用领域层；单独试 C++20 ranges/concepts/jthread，C++23 expected（先确认工具链支持）。
- Stage 7：测 p50/p95、吞吐、CPU/内存；跑 sanitizer/CI，部署到干净机器并记录 Kit。

验收：core tests 通过；每种坏帧有回归用例；长时间运行 UI 无阻塞；TLS 校验从未关闭。
