# 11 真实 x64：比较、跳转与循环

把 C++ 的 for 和最大值逻辑对应到 TEST、CMP 和条件跳转，重点区分有符号和无符号关系。

[C++ 入口](main.cpp) · [Windows x64 汇编](windows_x64.asm) · [Linux x86-64 汇编](linux_x64.S) · [回到课程总览](../README.md)

## 构建并运行

在本模块根目录执行（先回到含 CMakeLists.txt 和 tools 的目录，不能在当前课的子目录直接照抄相对路径）：

```powershell
# 默认 Debug；只编译本课，并运行新程序，显示实际值和自检结果。
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\Build-Demos.ps1 -Lesson 11 -Run

# 额外显示汇编目标文件的反汇编、机器码字节和指令。
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\Build-Demos.ps1 -Lesson 11 -ShowAssembly
```

需要 Windows x64/MSVC/MASM 或 Linux x86-64/GCC/Clang。没有原生汇编支持时，本课目标不会生成，脚本会明确报错；环境和 ABI 解释见课程总览。

## 预期观察

```text
n=0、1、5、100 时求和分别为 0、1、15、5050。
带符号 max(-1,1)=1。
无符号 max(UINT64_MAX,1)=UINT64_MAX。
INT64_MIN 与 INT64_MAX 的有符号比较通过。
```

末尾应为 PASS。这里只列关键观察；程序还会打印标题、实际/期望值或跟踪行。改了输入却没改期望值时，自检可能失败，用它帮助确认修改是否符合预想。

## 对照源码看

arch_sum_to_n 先 TEST 防止 n=0 仍执行循环；CMP r8,n 后 JB 按无符号计数继续。arch_signed_max 使用 JGE，arch_unsigned_max 使用 JAE，CPU 依靠标志规则解释同一组位。输入是受控小数值，传入极大 n 会执行极长循环。

## 动手改一处

尝试把 JGE 误改成 JAE，预测哪条边界检查失败。再改成 CMOV 实现同样行为，不要仅凭指令更少就断言性能更好。
