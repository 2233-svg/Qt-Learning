# 05 取指、译码、执行：自制 CPU

用一个 256 字节内存、8 位累加器和固定两字节指令的小机器执行求和循环。它是自定义教学 ISA，不执行真实 x86 程序。

[C++ 入口与实现](main.cpp) · [回到课程总览](../README.md)

## 构建并运行

在本模块根目录执行（先回到含 CMakeLists.txt 和 tools 的目录，不能在当前课的子目录直接照抄相对路径）：

```powershell
# 默认 Debug；只编译本课，并运行新程序，显示实际值和自检结果。
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\Build-Demos.ps1 -Lesson 05 -Run
```

## 预期观察

```text
PC 逐步从 0、2 到循环 4..16；每行显示 opcode、operand、ACC、Z、nextPC。
memory[0x80] 最初为 5，最终为 0。
memory[0x81] 和最终 ACC 为 15，总执行指令数为 39。
```

末尾应为 PASS。这里只列关键观察；程序还会打印标题、实际/期望值或跟踪行。改了输入却没改期望值时，自检可能失败，用它帮助确认修改是否符合预想。

## 对照源码看

第一字节为操作码，第二字节为立即数、地址或跳转目标。LOADI=0x10、LOAD=0x11、STORE=0x12、ADD=0x20、DEC=0x21、JNZ=0x30、HALT=0xFF。STORE/JNZ 不更新零标志，其他相关算术/加载指令会更新。JNZ 依赖 DEC 产生的 Z。

## 动手改一处

先手算第一次循环。把初始计数改为 3，预测结果和指令数；注意设为 0 会先 DEC 后回绕，不会自动得到空循环。增加前置零检查才可支持 n=0。
