# 14 从 C++ 到汇编清单和机器码

本节的 kernels.cpp 有两个简单函数，正常编译可执行程序之外，CMake 还独立生成未优化和优化后的汇编清单，用来比较代码形态。

[C++ 入口](main.cpp) · [待观察的函数](kernels.cpp) · [回到课程总览](../README.md)

## 构建并运行

在本模块根目录执行（先回到含 CMakeLists.txt 和 tools 的目录，不能在当前课的子目录直接照抄相对路径）：

```powershell
# 默认 Debug；只编译本课，并运行新程序，显示实际值和自检结果。
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\Build-Demos.ps1 -Lesson 14 -Run

# 生成并打印未优化/优化两份编译器清单。
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\Build-Demos.ps1 -Lesson 14 -ShowAssembly
```

## 预期观察

```text
arch_cpp_scale(7)=38。
arch_cpp_sum({10,20,30},3)=60；空范围=0。
listing/<配置>/kernels-debug.asm 与 kernels-optimized.asm（GCC/Clang 为 .s）。
```

末尾应为 PASS。这里只列关键观察；程序还会打印标题、实际/期望值或跟踪行。改了输入却没改期望值时，自检可能失败，用它帮助确认修改是否符合预想。

## 对照源码看

Windows 清单分别使用 /Od、/O2 和 /FAs；它们是独立的编译观察产物，不改变当前程序选择的 Debug/Release 配置。对照 arch_cpp_scale/arch_cpp_sum 标签，观察乘 5 是否变成 LEA、局部变量是否消失、求和是否被向量化；具体指令由编译器决定。

## 动手改一处

改一个小函数但保持语义检查，再重新生成两份清单。汇编清单是编译器的文本输出，目标文件反汇编还可以看到实际机器码字节和重定位位置。
