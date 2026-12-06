# 12 真实 x64：数组寻址与内存写入

用指针、长度和 uint64_t 元素做求和与逐项更新。方括号现在真的表示访存：每个元素 8 字节，所以用下标×8。

[C++ 入口](main.cpp) · [Windows x64 汇编](windows_x64.asm) · [Linux x86-64 汇编](linux_x64.S) · [回到课程总览](../README.md)

## 构建并运行

在本模块根目录执行（先回到含 CMakeLists.txt 和 tools 的目录，不能在当前课的子目录直接照抄相对路径）：

```powershell
# 默认 Debug；只编译本课，并运行新程序，显示实际值和自检结果。
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\Build-Demos.ps1 -Lesson 12 -Run

# 额外显示汇编目标文件的反汇编、机器码字节和指令。
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\Build-Demos.ps1 -Lesson 12 -ShowAssembly
```

需要 Windows x64/MSVC/MASM 或 Linux x86-64/GCC/Clang。没有原生汇编支持时，本课目标不会生成，脚本会明确报错；环境和 ABI 解释见课程总览。

## 预期观察

```text
初始 {1,2,3,4}：sum=10。
每项加 10：{11,12,13,14}，sum=50。
nullptr 配长度 0：sum=0，更新不访问内存。
{UINT64_MAX,1} 的无符号累加按模 2^64 得到 0。
```

末尾应为 PASS。这里只列关键观察；程序还会打印标题、实际/期望值或跟踪行。改了输入却没改期望值时，自检可能失败，用它帮助确认修改是否符合预想。

## 对照源码看

Windows 的 RCX=指针、RDX=长度、R8=更新量；Linux 的 RDI/RSI/RDX 分别对应它们。先看零长度 TEST/JZ，再看 ADD [base+index*8],delta。函数没有能力知道分配长度，调用者必须保证 count 不超过实际数组。

## 动手改一处

添加求最大值并定义空输入行为。用 VS 内存窗口对照数组更新，别通过故意越界来观察正常内存规则。
