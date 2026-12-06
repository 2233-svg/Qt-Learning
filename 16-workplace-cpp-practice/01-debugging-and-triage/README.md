# 01 缺陷复现、断点与调用栈

stdout 和 stderr 是两条流，终端或工具合并时显示顺序可能不同；本课核对诊断内容和退出码，不依赖两条流的显示先后。

场景：任务列表有 3 项、其中 2 项完成，旧实现用了 <=，多访问一次下标。这里用 at 抛异常让问题可控复现，不实际越界。

在本模块根目录执行：

```powershell
# 构建 Debug 并运行修复版，预期 completed=2、PASS。
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\Practice.ps1 -Lesson 01 -Run
# 运行故意错误版，打印访问 0/1/2/3；预期 E_RANGE，原程序退出码 2。
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\Practice.ps1 -Lesson 01 -Run -Reproduce
```

在 VS 用“打开文件夹”打开本模块，选 work01_triage。在程序调试参数中设 --bug，给 legacy_summary 的 at 行加断点或条件 index==3，F5。看 jobs.size()、index 和调用栈；切换 C++ 异常设置到“引发时中断”还能在异常抛出点停下。修复版用范围 for，把输入范围与循环边界关联，不只是把失败藏进 catch。

操作顺序：记录环境与完整命令 → 缩到最小输入 → 确认可稳定重现 → 判断编译/链接/运行哪层失败 → 看第一处异常与调用栈 → 修复 → 运行正常、空和原失败输入。不要连续随机改配置直到“看起来好了”。

本课 CTest 核对固定版退出 0、空输入退出 0、复现版退出 2 和 E_RANGE、未知参数退出 64 和 usage。填写 [缺陷记录模板](../templates/bug-report.md)，让另一个人不用猜你做了什么就能重现。

扩展：设数据断点查谁修改一个变量；学习 VS 保存/打开崩溃转储及匹配 PDB、EXE。转储可能含内存中的私密数据，先了解团队采集/传递规则，不能认为有 dump 就一定能从错误行恢复源码上下文。
