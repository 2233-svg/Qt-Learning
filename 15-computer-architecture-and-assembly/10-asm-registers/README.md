# 10 真实 x64：寄存器与算术

C++ 只负责传入参数和检查结果，函数体由汇编文件实现。Windows 用 MASM、Linux/x86-64 用 GAS Intel 语法。

[C++ 入口](main.cpp) · [Windows x64 汇编](windows_x64.asm) · [Linux x86-64 汇编](linux_x64.S) · [回到课程总览](../README.md)

## 构建并运行

在本模块根目录执行（先回到含 CMakeLists.txt 和 tools 的目录，不能在当前课的子目录直接照抄相对路径）：

```powershell
# 默认 Debug；只编译本课，并运行新程序，显示实际值和自检结果。
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\Build-Demos.ps1 -Lesson 10 -Run

# 额外显示汇编目标文件的反汇编、机器码字节和指令。
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\Build-Demos.ps1 -Lesson 10 -ShowAssembly
```

需要 Windows x64/MSVC/MASM 或 Linux x86-64/GCC/Clang。没有原生汇编支持时，本课目标不会生成，脚本会明确报错；环境和 ABI 解释见课程总览。

## 预期观察

```text
(42+10) XOR 0x55 = 97。
UINT64_MAX+1 回绕后 XOR 0x55 = 85。
0xFFFFFFFF12345678 写到 EAX 后，返回 RAX=0x0000000012345678。
```

末尾应为 PASS。这里只列关键观察；程序还会打印标题、实际/期望值或跟踪行。改了输入却没改期望值时，自检可能失败，用它帮助确认修改是否符合预想。

## 对照源码看

从 arch_register_mix 的 LEA、XOR、RET 开始读。LEA 计算表达式但不取内存；arch_zero_extend32 通过写 EAX 演示 32 位寄存器写入的零扩展。这里用到的寄存器均按对应 ABI 允许被函数破坏。

## 动手改一处

加一个只改 AL 的函数，事先设置 RAX 高位，观察剩余位是否保留；再比较写 EAX 的结果。
