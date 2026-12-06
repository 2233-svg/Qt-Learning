# 02 测试失败路径，而不是只看到 PASS

规格：任务 ID 必须是完整的十进制数字，范围 1..1000；空串、负数、0、尾随字母和超大数都拒绝。from_chars 解析一部分成功不代表整个输入合法，必须检查 ptr 到末尾。

```powershell
# 在本模块根目录编译并运行全部 8 个表驱动用例，显示每个实际值与期望值。
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\Practice.ps1 -Lesson 02 -Run
# 通过 CTest 分别执行 8 个独立用例；某一个失败会指出用例名称。
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\Practice.ps1 -Lesson 02 -Test
```

用例覆盖 42、1、1000、0、-1、42oops、超长数字和空串。先删去 result.ptr 的检查再运行，trailing 应失败；恢复后通过。这样证明测试能抓住真实缺陷，不是把实现抄进 expected。保留原失败输入作为回归样本。

下一步回到 [GoogleTest 练习](../../04-gtest-practice/README.md)：把这张表改成参数化测试，断言 parse_job_id 的值和失败状态；用 ASSERT 检查 optional 非空再解引用；不同测试数据不能依赖执行顺序。

区分单元测试、组件测试、接口联调和 GUI 手动验收。测试数量或覆盖率不能证明断言有效；成功路径、边界、失败分类、资源上限和状态隔离各自需要检查。本课用无网络依赖的小型检查器，未给你原有练习填答案。
