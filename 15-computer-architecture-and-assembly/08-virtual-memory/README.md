# 08 页表、TLB 与访问权限

16 位虚拟地址按 256 字节分页：高 8 位是页号，低 8 位是偏移。转换先查 TLB，未命中再查页表；写操作还要检查权限。

[C++ 入口与实现](main.cpp) · [回到课程总览](../README.md)

## 构建并运行

在本模块根目录执行（先回到含 CMakeLists.txt 和 tools 的目录，不能在当前课的子目录直接照抄相对路径）：

```powershell
# 默认 Debug；只编译本课，并运行新程序，显示实际值和自检结果。
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\Build-Demos.ps1 -Lesson 08 -Run
```

## 预期观察

```text
VPN 0x12 -> PFN 0x2A：0x1234 -> 0x2A34。
同页 0x1255 -> 0x2A55；首次 walk=1，第二次 hit=1。
只读页写入报告 protection fault，未映射页报告 page fault。
映射 0x22->0x31 后重试成功；重映射 0x12->0x40 后得到 0x4034。
```

末尾应为 PASS。这里只列关键观察；程序还会打印标题、实际/期望值或跟踪行。改了输入却没改期望值时，自检可能失败，用它帮助确认修改是否符合预想。

## 对照源码看

看 `map` 为什么清除旧 TLB 项：否则页表已改、缓存仍旧，会返回错误的物理地址。本例 TLB 只有两项，满时按 VPN 淘汰以简化实现，未声称它是硬件的真实替换策略。缺页不意味着必然发生磁盘 I/O。

## 动手改一处

把 TLB 改成 LRU；记录 hit、walk 和 fault 各自次数。再加不同进程的地址空间编号，防止同 VPN 的转换串用。
