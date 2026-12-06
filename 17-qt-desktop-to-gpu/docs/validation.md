# 验证记录 · 2026-12-06

本记录只列实际执行过的检查。每节的改造题仍由学习者完成，当前参考工程没有合成最终桌面产品。

## 环境

- Windows x64；MSVC 19.51，Visual Studio 18 生成器，MASM ml64。
- Qt 6.11.1 MinGW 64 / GCC 13.1 / Ninja；安装的是 Release Qt 运行库，自己的源码使用 Debug 构建。
- 实际 OpenGL/Vulkan 渲染设备：AMD Radeon(TM) Graphics。
- Vulkan-Headers v1.3.290；Qt qsb 生成 shader pack 并提取 SPIR-V；Vulkan instance 请求 API 1.1。
- Windows PowerShell 5.1 和 PowerShell 7 均执行过构建助手。

不在仓库提交上述环境的绝对路径或二进制。换电脑需按总 README 选择 kit。

## 已执行

| 检查 | 结果与范围 |
|---|---|
| 核心 MSVC Debug | 04 协议、05 正确性、06 真实 MASM，3/3 CTest PASS |
| 核心 MSVC Release | 通过统一脚本，3/3 CTest PASS；另运行了默认尺寸的性能测量 |
| Qt MinGW Debug 全套 | 8/8 CTest PASS，含 01–03、核心 04–06、OpenGL/Vulkan GPU 读取检查 |
| GNU x64 汇编 | MinGW 实际编译 native_x64.S，边界位计数与 C++ 参考一致 |
| Qt 模型/后台任务 | QAbstractItemModelTester、编辑/过滤/删除边界、正常投递 3 项、预先取消投递 0 项 |
| SQLite | 真正建立旧库、迁移、绑定含引号标题、重复键、冲突、批量回滚、关闭后重开读到 2 行 |
| HTTP | 实际回环 socket、QNetworkAccessManager、成功/幂等/400/404/405/409/413、重复 Content-Length、超大长度、分段发送 |
| Qt 部署 | 顺序 windeployqt；根据 CMake 实际 Qt6Core 文件选择 Release 插件，补齐 offscreen 测试插件 |
| 独立运行 | 从 PATH 移除 Qt/MinGW 后，部署目录内 01、07、08 仍运行成功 |
| OpenGL 图片 | renderer=AMD Radeon(TM) Graphics，frames=3，中心 RGB=148,126,120；截图中三角形完整 |
| Vulkan 图片 | device=AMD Radeon(TM) Graphics，frames=2，中心 RGB=148,126,120；截图中三角形完整 |
| 构建助手 | List、单课 Build/Run/Test、全套 Qt Test、08 Smoke、01 Snapshot；Windows PowerShell 5.1 的 Run/Test/Snapshot 通过 |
| Vulkan 下载选项 | 显式 -FetchVulkanHeaders 完成固定归档获取、配置、构建及真实 smoke；也验证了本地头文件路径模式 |
| 仓库回归 | 根 tools/build.ps1 的 13 个默认项目全 PASS；Qt/GTest 等可选旧项目未重新纳入本轮 |

测试原始结果在忽略的 `.build` 中：统一报告 `verification-report.json`，逐课 `Testing/Temporary/LastTest.log`，部署日志 `deploy-*.log`。01/07/08 截图也只保留在本机构建目录。

## 尚未覆盖

- Linux/macOS、ARM64、Qt MSVC kit、完整 Debug Qt 库和跨电脑部署包。
- GUI 人工交互全流程、高 DPI 多屏切换、无障碍、长时间反复开启/关闭与设备丢失。
- 双终端 PowerShell 人工请求步骤未单独执行；HTTP 正常/错误/分段行为由实际回环自检覆盖。
- Qt 工作台尚未接上 SQLite 和 HTTP；这些是逐课练习与综合作业。
- 后端没有 TLS/认证、完整 HTTP 兼容性、并发数据库工作线程或生产服务治理。
- 性能数字不是跨机器基准；没有把某种访问顺序一定更快作为通过条件。
- Vulkan validation layer、独立交换链/同步、纹理/模型加载、压力与 GPU 性能分析。

GPU CTest 只在 COURSE_GPU_TESTS=ON 时注册。环境不足时返回 77，CTest 记为 Skipped；这次本机两种 GPU 检查均实际通过。渲染失败、画面为空或 shader/pipeline 创建失败返回 1。

## 修正过的环境差异

Debug 应用不一定链接 Debug Qt。此机 Qt 只提供 Qt6Core.dll，强行 windeployqt --debug 会找不到平台插件；助手改为读取 CMake 解析出的 Qt 目标文件，并按它部署。自己的编译配置保持 Debug。

Windows PowerShell 5.1 对 ConvertFrom-Json 顶层数组的管线枚举与 PowerShell 7 不同；助手改为先赋值再枚举，并验证了逐课选择。部署工具的原生 stderr 在 5.1 中可能被包装成 ErrorRecord，助手保留退出码并把部署输出写到日志。
