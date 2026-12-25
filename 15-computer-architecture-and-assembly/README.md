# 计算机组成原理与 x64 汇编 Demo

从仓库根目录运行 `.\tools\build.ps1 -Practice architecture -Configuration Debug` 构建本项目的可视化练习。Visual Studio 生成器默认将程序放在 `.build/numbered/practice-architecture/Debug/Debug/architecture_practice.exe`。

工作台现有 **13 节引导**，按“预测 → 改一处 → 观察 → 独立做原题”推进。[课程设计与原题衔接](workbench/课程设计.md)列出每节目标和对应任务。

学完 C++ 的整数、数组、指针和函数后，就可以从这里开始。课程共 14 节：01–09 用可运行的 C++ 模型观察组成原理，10–13 用独立汇编文件与 C++ 互调，14 对照编译器生成的汇编和目标文件中的机器指令。目录序号 15 是新增模块编号，不要求先学完 Qt。

每节都有带序号的文件夹、说明、实际输出和确定性结果检查。先预测输出，再运行、改一个输入、重新构建，最后解释为什么改变。源码和窄字符串使用 UTF-8；Windows 控制台启动时设置 UTF-8 代码页。

## 先运行一节

在 PowerShell 中进入本项目文件夹。下面的脚本从自身位置定位源码和构建目录，不要求你手动配置 MSVC 环境；Windows 会查找已安装的 VS 2022/2026，使用对应的 Visual Studio 生成器。默认配置为 **Debug**。

```powershell
# 只列课程编号、构建目标和名称，不编译，不修改源码。
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\Build-Demos.ps1 -List

# 配置、只编译第 01 节，再运行，显示补码、截断和位字段的实际结果。
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\Build-Demos.ps1 -Lesson 01 -Run

# 配置、构建全部适用课程并运行自检；成功时有 CTest 摘要。
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\Build-Demos.ps1 -Test

# 编译并运行所有适用课程，逐节显示实际输出；比 CTest 的成功摘要更详细。
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\Build-Demos.ps1 -Run
```

`-Lesson 01` 到 `14` 选单节，省略时选全部；`-Run` 真正启动程序，`-Test` 运行 CTest，`-Configuration Release` 选择 Release。不带这些开关时只构建，不会出现程序计算结果。构建失败时脚本停止，不启动旧 exe。ExecutionPolicy Bypass 只作用于这一次 PowerShell 进程。

Windows 的默认构建目录为仓库根 `.build/numbered/architecture/Debug`，VS 多配置生成器的 exe 在其 `Debug/` 子目录。如果已有缓存属于另一生成器，脚本会另用带生成器名称的目录；**以脚本打印的 Build directory 和 Run 路径为准**。项目不向源文件夹写 exe。

## 学习顺序和预期结果

各节标题链接到对应目录中的操作说明；汇编节还附源码逐步阅读提示。

| 顺序 | 主题 | 应观察到的结果 |
|---|---|---|
| [01](01-number-representation/README.md) | 进制、补码、位运算 | `0xFE` 按 8 位补码解释为 -2；250+10 截低 8 位得到 4 |
| [02](02-logic-and-alu/README.md) | 全加器与 ALU 标志 | 127+1 的 OF=1、CF=0；255+1 的 CF=1、ZF=1 |
| [03](03-memory-layout/README.md) | 字节序、对齐、数组地址 | 显式小端解码得到 `0x12345678`；看到成员偏移和数组地址 |
| [04](04-floating-point/README.md) | IEEE 754 与舍入 | 1.5 的符号=0、指数=127、小数域=`0x400000`；看到十进制误差 |
| [05](05-fetch-decode-execute/README.md) | 自制 CPU 取指、译码、执行 | 39 条指令完成 5+4+3+2+1=15；逐步打印 PC、操作码、ACC、Z |
| [06](06-pipeline-hazards/README.md) | 五级流水线与转发 | 声明的模型中，无转发 11 周期，有转发 8 周期 |
| [07](07-cache-locality/README.md) | 直接映射、组相联、局部性 | 顺序读 64 字节有 60 次命中；冲突序列直接映射 0 次、两路 4 次 |
| [08](08-virtual-memory/README.md) | 页表、TLB、缺页与权限 | `0x1234 -> 0x2A34`；只读保护、缺页重试和 TLB 失效都被检查 |
| [09](09-io-and-interrupts/README.md) | MMIO、轮询、中断 | 轮询 3 次；中断模型等待期间完成 3 单元其他工作，处理 1 次中断 |
| [10](10-asm-registers/README.md) | 真正的 x64 寄存器操作 | `(42+10) XOR 0x55=97`；写 EAX 清零 RAX 高 32 位 |
| [11](11-asm-branches-and-loops/README.md) | 条件跳转与循环 | sum(0)=0、sum(5)=15；带符号/无符号比较同一位模式会不同 |
| [12](12-asm-memory-and-arrays/README.md) | 汇编数组寻址 | 数组和 10，加 10 后变 50；空范围不读内存 |
| [13](13-asm-calling-convention/README.md) | CALL、RET、栈与 C++ 互调 | C++→汇编→C++ 得到 18；五个参数求和=15 |
| [14](14-cpp-to-assembly/README.md) | C++→汇编清单→机器码 | 7*5+3=38；生成未优化和优化清单，可对照源函数 |

各节正常退出码为 0，并在打印具体结果后显示 PASS；失败返回 1。第 04 节在不支持 IEEE binary32 的机器上返回 77/SKIP，CTest 会标为跳过。

## 平台和真实汇编

| 环境 | 01–09、14 | 10–13 原生汇编 |
|---|---|---|
| Windows x64 + MSVC + Windows SDK/CMake | 可构建 | MASM `ml64` 编译 `windows_x64.asm`，使用 Windows x64 ABI |
| Linux x86-64 + GCC/Clang | 可构建 | GAS Intel 语法 `linux_x64.S`，使用 System V AMD64 ABI |
| Windows MinGW、ARM64、macOS 等 | C++17 模型按编译器能力构建，14 清单需支持的编译器 | 当前没有适配，配置时明确不生成这些目标 |

Windows 的 MASM 随 VS 的“使用 C++ 的桌面开发”工具集提供，无需另装 NASM。本项目不使用 MSVC x64 不支持的内联 `__asm`。汇编目标必须实际汇编并链接；环境不支持时不会用 C++ 函数冒充。

只练 C++ 模型时可在 CMake 配置加 `-DARCH_BUILD_NATIVE_ASM=OFF`，此时应有 10 个适用课程测试。显式构建缺失的汇编课会报错解释所需平台。

## 修改后重新编译

例如改了第 12 节源码，在本项目目录执行：

```powershell
# 只重新构建第 12 节并启动新程序，打印数组修改前后的值。
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\Build-Demos.ps1 -Lesson 12 -Run

# 第 10 节额外反汇编刚生成的汇编目标文件，显示地址、机器码字节、指令。
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\Build-Demos.ps1 -Lesson 10 -Run -ShowAssembly

# 第 14 节额外打印两份编译器清单，通常比程序输出长很多。
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\Build-Demos.ps1 -Lesson 14 -Run -ShowAssembly
```

`-ShowAssembly` 适用于 10–14。10–13 在 Windows 自动找到 dumpbin，Linux 需要 objdump；14 读取构建目录的清单。无输出时先分清自己运行的是“构建命令”“CTest 摘要”还是带 `-Run` 的实际程序。

## 在 Visual Studio 中单步

选择“文件 → 打开 → 文件夹”，打开本项目，让 CMake 配置完成；选 x64-Debug，在 CMake 目标中选本节 exe，F5 调试。打开文件夹方式的默认 IDE 构建目录可能是本项目的 `out/build/x64-Debug`，与脚本共用的仓库 `.build` 是两套缓存。**编译哪个目录，就运行那个目录的 exe**。本项目没有另附手写 `.sln`。

在汇编函数下断点后，可打开“调试 → 窗口 → 反汇编 / 寄存器 / 内存”，观察 RAX、参数寄存器、RSP、数组内容。第 13 节在 CALL 前后比较 RSP；调试操作和 ABI 对照见[寄存器与调用约定](docs/01-registers-and-abi.md)。不要指望 Release 的每个源码变量都能在调试器中看到。

## 统一构建与其他平台

在仓库根目录：

```powershell
# 使用统一入口构建本项目 Debug，并运行所有适用 CTest。
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\build.ps1 -Project architecture -Configuration Debug
```

Linux/x86-64 在本项目目录：

```sh
# 配置独立 Debug 构建；GCC/Clang 与汇编器应已安装。
cmake -S . -B build -DCMAKE_BUILD_TYPE=Debug
# 构建所有适用目标；有真实 .S 源码，不需链接外部教学库。
cmake --build build --parallel 2
# 运行自检；成功时是摘要，失败时显示对应程序输出。
ctest --test-dir build --output-on-failure
# 直接运行第 13 节，显示互调结果。
./build/asm13_calls
```

## 继续练什么

[课程地图与 C++ 对应](docs/00-learning-map.md)说明先修和模型边界，[练习题与后续缺口](docs/02-exercises-and-next-topics.md)给出逐节改造任务。不要根据模型命中率推断本机硬件配置，也不要把一条 C++ 语句固定对应到某条指令；读编译结果时必须同时看编译器、优化级别和 ABI。

本机实际验证范围见[验证记录](docs/03-validation.md)。
