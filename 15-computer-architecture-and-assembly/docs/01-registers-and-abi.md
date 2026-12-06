# 01 x64 寄存器、调用约定与 Visual Studio 调试

本课程使用 Intel 语法：大部分指令写作 `操作码 目的, 来源`。例如 `mov rax, rcx` 复制 RCX 的位模式到 RAX；`mov rax, [rcx]` 从 RCX 所指的内存读 8 字节。`lea rax, [rcx+rdx]` 只计算地址形式的算术表达式，不读该地址。

| 寄存器名称 | 宽度 | 本课程用法 |
|---|---|---|
| RAX / EAX / AX / AL | 64 / 32 / 16 / 8 位 | 返回值、累加；写 EAX 会清零 RAX 的高 32 位，写 AX/AL 不会 |
| RCX、RDX、R8、R9 | 64 位 | Windows x64 前四个整数/指针参数 |
| RDI、RSI、RDX、RCX、R8、R9 | 64 位 | Linux System V 前六个整数/指针参数 |
| RSP | 64 位 | 当前栈顶；CALL 压入返回地址，RET 取回返回地址 |
| RIP | 64 位 | 指令指针；普通 MOV 不能像一般寄存器一样随意写它 |
| RFLAGS 中 CF/ZF/SF/OF | 标志位 | 无符号进位、零、符号、有符号溢出，配合条件跳转 |

名称相似不代表不同的独立寄存器：EAX 和 RAX 是同一寄存器的不同宽度视图。`cmp a,b` 按减法更新标志但不保存差值；`jge` 使用有符号关系，`jae` 使用无符号关系，见第 11 节。

## 第 13 节的 Windows 栈

进入 `arch_call_cpp` 时，RSP 通常是 8 mod 16，因为 CALL 已压入 8 字节返回地址。汇编再执行 `sub rsp, 28h`，分配 32 字节 shadow space 加 8 字节对齐；下一条 CALL 之前 RSP 对齐到 16 字节。返回时先 `add rsp, 28h`，再 RET。

```text
arch_sum_five 入口、尚未调整 RSP 时：
[RSP+00h]  返回地址
[RSP+08h]  shadow space 起点
   ...    调用者预留的 32 字节区域
[RSP+28h]  第五个整数参数 e（28h = 十进制 40）
```

所以“第五个参数位于 RSP+40”只针对本例函数入口的 Windows ABI；自己 sub/push 后偏移会变。Linux System V 的第五个整数参数在 R8，本例 `.S` 按另一套规则实现。`extern "C"` 提供便于汇编引用的链接名称，不会把 Windows 的调用约定转换成 Linux 的调用约定。

Windows x64 的 RBX、RBP、RDI、RSI、R12–R15 等为非易失寄存器，函数改动它们时需恢复；RAX、RCX、RDX、R8–R11 等可以被调用破坏。本例仅使用相应平台的易失寄存器，不假设 CALL 后参数寄存器保持原值。Windows 非叶函数还用 FRAME/.allocstack 提供展开信息。

## 在 Visual Studio 核对

1. 用“打开文件夹”打开本项目并选 x64-Debug。在 CMake 目标里选 `asm13_calls`。
2. 在 `arch_cpp_mix` 的 return 行或汇编 `arch_call_cpp` 入口设断点，按 F5。
3. 暂停后打开“调试 → 窗口 → 反汇编”，可按指令单步；如果找不到汇编源码，反汇编窗口仍可查看指令。
4. 打开寄存器、监视和内存窗口。第 13 节核对 RCX=4、RDX=5；回调返回 17，汇编加 1 后 RAX=18。CALL 可能先经过链接器跳板，继续单步到目标函数即可。
5. 在第 12 节把数组指针加入内存窗口，按 8 字节查看；对照 `[基址+下标*8]`。ASLR 和栈布局会改变地址，不要照抄某次绝对地址。

有些 VS 设置需要启用“地址级调试”才能显示寄存器窗口。Debug 便于观察源码与栈；优化版本可能消除变量、改用 SIMD 或内联，因此寄存器不保证按源码逐句变化。
