# 06 · 从 C++ 调用真正的 x64 汇编

先掌握整数、位运算、指针和函数。计组入门从[第 15 模块](../../15-computer-architecture-and-assembly/README.md)的 01 开始；这里用一个小函数把 CPU 查询、调用约定和反汇编连起来。

```powershell
.\17-qt-desktop-to-gpu\tools\Practice.ps1 -Lesson 06 -Run
.\17-qt-desktop-to-gpu\tools\Practice.ps1 -Lesson 06 -Test
```

第一条输出 CPUID 厂商字符串及真实汇编函数的位计数，0、1、0xFF、最高位、全 1 的预期结果分别为 0、1、8、1、64；第二条将这些结果交给 CTest。没有原生汇编支持时会明确打印只运行 C++，不把替代实现当作汇编验证。

## 看哪几个文件

- `main.cpp`：C++ 参考实现和 CPUID 只读查询。厂商字符串不是性能排名。
- `windows_x64.asm`：MSVC/MASM，Windows x64 第一个整数参数在 RCX，返回值在 RAX。
- `native_x64.S`：MinGW/Linux x64 的 GNU 汇编。Windows 用 RCX；Linux System V 第一个参数在 RDI，入口转入 RCX。

算法每次执行 `value &= value - 1`，消掉最低的一个 1；循环次数就是置位数。没有使用 POPCNT，因此不依赖该 CPU 扩展。别把“CPU 支持某指令”和“当前程序生成了某指令”混为一谈。

## 你来做

1. 在 VS 调试器给 course_popcount 下断点，打开寄存器和反汇编；输入 0xFF，记录 RCX 每次变小的值与 RAX 结果。
2. 添加 1000 个确定种子的随机 uint64_t，与 C++ 参考逐项比较，特别保留 0 与最高位测试。
3. 分别编译 Debug、Release，比较 reference_count 的机器码；解释源代码行数为什么不等于指令数量。
4. 扩展为数组位计数，先画出指针/长度/返回值的 ABI，检查非易失寄存器保存和边界，不能读过数组尾部。

MinGW 可运行 `objdump -d '构建目录/path06_machine.exe'`：`-d` 反汇编代码段，会输出很多指令，可搜索 course_popcount。MSVC 在 Developer PowerShell 使用 `dumpbin /disasm 'exe路径'`；`/disasm` 输出反汇编。工具不在 PATH 时先打开对应开发终端，不要把“命令不存在”当作源码编译失败。

本节不写特权指令或修改系统。接下来转向 GPU，先补向量、矩阵、齐次坐标和插值。回到[总路线](../README.md)。
