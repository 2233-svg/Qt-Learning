# C++ 文件 I/O 分级练习

工作台提供 **6 章、27 节**。用顶部两个下拉框选课，左侧编辑当前小节的代码。切换小节时保存草稿。[课程目录](workbench/课程设计.md)

从仓库根目录运行 `.\tools\build.ps1 -Practice io -Configuration Debug`。Visual Studio 生成器默认将新版工作台放在 `.build/numbered/practice-io/Debug/Debug/io_practice.exe`。

- 按 **Ctrl+Enter** 运行。右侧用卡片显示实际读写值，可单步、播放或定位生成观测的代码行。
- 展开「输入与参数」可填写标准输入和运行参数。含空格的参数用双引号括起来。
- 输出文件卡片在读写结果下方，显示相对路径、字节数，以及最多前 2048 字节的文本或十六进制预览。同一节重跑后，可以核对上次的内容与字节数。
- 每次运行使用独立临时目录。若当前小节还没有自己的草稿，会尝试载入此前在对应主题保存的实作代码。

## 先这样开始

1. 在 Visual Studio Installer 中确认安装了“使用 C++ 的桌面开发”、Windows SDK 和 CMake 工具。建议 Visual Studio 2022 或更新版本。
2. Visual Studio 选择 **文件 → 打开 → 文件夹**，打开当前包含 `CMakeLists.txt` 的目录。
3. 等 CMake 配置完成。项目使用 C++17，无第三方依赖，不需要联网下载库。
4. 阅读 [基础知识](docs/01_基础知识.md)，打开 [第一题](exercises/01_write_text.cpp)，先读中文注释，再自己添加头文件和 `main()`。
5. 写好后，在启动项中选择 `io01_write_text.exe`，生成并运行。若界面找不到目标，使用下面的命令行方式，或查看 [环境与调试](docs/02_环境与调试.md)。
6. 完成 [验收方法](docs/03_验收方法.md) 的正常、边界、失败三类检查，再勾选 [练习进度](练习进度.md)。

`exercises/` 中的独立任务初始状态没有 `main()`。默认“全部生成”只执行 `practice_ready`。完成代码后，再选择对应目标构建运行。

## 六个阶段

| 阶段 | 题号 | 内容 | 达成目标 |
|---|---|---|---|
| 1 入门 | 01–04 | 写文本、读行、追加、格式化输入 | 建立完整读写与检查流程 |
| 2 基础进阶 | 05–08 | 流状态、RAII、分块二进制、随机定位 | 面对 EOF、短读和失败不丢数据 |
| 3 实用开发 | 09–12 | 路径、遍历、UTF-8、CSV | 处理实际文件名和文本格式 |
| 4 工程能力 | 13–16 | 配置、二进制协议、外部排序、日志 | 建立可校验、有资源上限的实现 |
| 5 深入机制 | 17–20 | 替换、并发、映射、持久性 | 理解 Windows I/O 与保证边界 |
| 6 综合挑战 | 21–24 | 损坏输入、基准、备份、持久化存储 | 用故障测试验证工程质量 |

建议先练文本读写，再用空文件与单换行、二进制短读、引号内逗号等小节核对边界行为。

映射和刷新小节使用 Windows API。平台替换、Release 性能计时、备份提交和完整恢复可用下文的命令行流程验证。

## 项目结构

```text
05-cpp-file-io-practice/
  CMakeLists.txt           构建配置：一个练习一个目标
  cmake/                  自动路径配置模板
  exercises/              24 份只有中文题目的 C++ 文件
  data/                   只读使用的测试素材、格式规范、manifest.json
  docs/                   知识讲解、运行方法、验收方法
  tools/                  构建/运行助手、大文件生成器
  sandbox/                你的输出、临时文件和故障实验
  练习进度.md             自测与进度记录
```

请不要修改 `data` 原件。要测试截断、删除或覆盖，先复制到自己题目的 `sandbox` 子目录。构建目录 `build`、Visual Studio 的 `out/.vs` 和 `sandbox` 生成物已加入 `.gitignore`。

## 命令行：只构建自己写好的题目

在本项目根目录打开 PowerShell：

```powershell
cmake -S . -B build
cmake --build build --config Debug --target io01_write_text
& .\build\bin\Debug\io01_write_text.exe
```

这里的 `io01_write_text` 要换成你完成的目标名，全部目标见 [练习进度](练习进度.md)。不要省略 `--target` 后把默认构建成功误认为题目实现通过。

也可以用可选的辅助脚本（仍然不会替你写 C++）：

```powershell
.\tools\练习助手.ps1 -Target io01_write_text -Run
.\tools\练习助手.ps1 -Target io22_io_benchmark -Configuration Release -Run
```

如果系统策略阻止脚本执行，可以一直使用上面的三个 CMake/运行命令，无须修改系统策略。

## 中文路径与工作目录

CMake 会生成 `practice_paths.h`，包含两个工程路径宏：

- `IO_PRACTICE_DATA_DIR_UTF8`：测试数据目录。
- `IO_PRACTICE_OUTPUT_DIR_UTF8`：输出根目录 `sandbox`。

你可以自己 `#include "practice_paths.h"`，再用 `std::filesystem::u8path` 转成路径。头文件不包含函数、入口或题目实现。使用这些绝对根路径后，从不同工作目录启动也能找到素材；将工程移动到别的位置后重新配置 CMake。

源文件采用 UTF-8，MSVC 已启用 `/utf-8`。这只解决源码编码；终端显示乱码和文件编码应分别诊断，详见环境文档。

## 学习方式

先做 01–08，建立“检查打开、检查每次 I/O、理解 EOF”的习惯。每一题都先写可运行的最小版本，然后补边界、错误和资源检查。遇到问题记录失败文件、输入和实际结果，再定位原因。不要一次实现所有高阶题，也不要一开始就用原生 Windows API 替代所有标准流。

自测可用手写检查、命令行比较或你此前学过的 GTest。本项目不预置测试答案；验收数据和明确规格能让你独立验证。
