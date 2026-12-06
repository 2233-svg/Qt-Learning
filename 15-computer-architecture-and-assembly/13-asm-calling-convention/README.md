# 13 真实 x64：栈、调用约定和互调

C++ 调汇编 arch_call_cpp，汇编 CALL 回 C++ 的 arch_cpp_mix，再给返回值加 1。另一个函数接收五个参数，观察第五个参数的位置。

[C++ 入口](main.cpp) · [Windows x64 汇编](windows_x64.asm) · [Linux x86-64 汇编](linux_x64.S) · [回到课程总览](../README.md)

## 构建并运行

在本模块根目录执行（先回到含 CMakeLists.txt 和 tools 的目录，不能在当前课的子目录直接照抄相对路径）：

```powershell
# 默认 Debug；只编译本课，并运行新程序，显示实际值和自检结果。
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\Build-Demos.ps1 -Lesson 13 -Run

# 额外显示汇编目标文件的反汇编、机器码字节和指令。
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\Build-Demos.ps1 -Lesson 13 -ShowAssembly
```

需要 Windows x64/MSVC/MASM 或 Linux x86-64/GCC/Clang。没有原生汇编支持时，本课目标不会生成，脚本会明确报错；环境和 ABI 解释见课程总览。

## 预期观察

```text
输入 (4,5)：C++ 回调 4*3+5=17，汇编加 1 后返回 18。
输入 (0,0)：返回 1。
五个参数 1、2、3、4、5：求和 15。
```

末尾应为 PASS。这里只列关键观察；程序还会打印标题、实际/期望值或跟踪行。改了输入却没改期望值时，自检可能失败，用它帮助确认修改是否符合预想。

## 对照源码看

Windows 版本的 sub rsp,28h 为 32 字节 shadow space 和 8 字节对齐留空间，返回前加回；PROC FRAME 和 .allocstack 描述展开信息。arch_sum_five 是叶函数，入口时第五参数位于 [rsp+28h]。Linux 第五参数在 R8，不使用 Windows 的 shadow space。

## 动手改一处

先在 CALL 前后看 RSP，再增加第六参数。改非易失寄存器必须恢复；不能看到某次回调没改 RCX 就假定所有回调都保留它。
