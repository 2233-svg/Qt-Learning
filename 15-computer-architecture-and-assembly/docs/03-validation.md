# 03 验证记录

验证日期：2026-12-06。环境：Windows x64，CMake 4.4.3，Visual Studio 18 2026 生成器，MSVC 19.51 与 ml64。日常脚本用 Windows PowerShell 5.1 执行。

| 检查 | 实际结果 |
|---|---|
| 全模块 Debug 构建与 CTest | 14/14 PASS，10–13 实际汇编并链接 MASM 对象文件 |
| 全模块 Release 构建与 CTest | 14/14 PASS |
| ARCH_BUILD_NATIVE_ASM=OFF | 不生成 10–13，剩余 10/10 PASS，不使用 C++ 替代汇编 |
| Build-Demos.ps1 -List | 列出 14 节编号、目标和中文标题 |
| Build-Demos.ps1 -Run -Test | 自检后逐节打印实际结果，14 节全部通过 |
| 第 10 节 -ShowAssembly | dumpbin 成功显示汇编对象的 LEA/XOR/MOV/RET 及实际机器码字节 |
| 第 14 节 -ShowAssembly | 成功生成并读取 kernels-debug.asm、kernels-optimized.asm |
| 仓库统一 tools/build.ps1 -Jobs 4 | 11 个默认项目全部 PASS，包含新增 architecture 和现代 C++ 的 45 项检查 |

第 10 节对象文件实际显示的函数片段为：

```text
48 8D 04 11       lea rax,[rcx+rdx]
48 83 F0 55       xor rax,55h
C3                ret
8B C1             mov eax,ecx
C3                ret
```

第 14 节本机未优化版本用 IMUL 实现乘 5，优化版本用 LEA/ADD；优化后的求和函数还含 SSE2 指令。它们是这次编译的观察结果，不要求其他编译器输出相同指令。

实际演示检查包含：补码/截断、全加器真值表和溢出标志、字节解码和对齐、浮点分类、CPU 正常结束/非法指令/执行预算、两种转发排程、缓存冲突、页权限/缺页/重映射、设备轮询/中断应答，以及汇编零输入、数组空范围、无符号回绕、带符号极值和五参数互调。

本次未在 Linux、macOS 或 ARM 上执行；Linux x86-64 的 GAS/System V 源码已提供，需在对应环境按 README 验证。未完成 Visual Studio 可见窗口中的逐步调试，也没有测量真实硬件缓存、流水线、中断或性能计数器。GoogleTest、Qt 和其他可选项目不在此次默认回归范围。

生成的 exe、对象、汇编清单、日志和 CMake 缓存均在忽略的 .build 目录，不写入课程源码或提交到仓库。
