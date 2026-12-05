# 验证记录

拆分后逐题构建并检查，不再使用按版本汇总的可执行程序。
验证日期：2026-11-10。Windows x64，Visual Studio 2022，MSVC 19.44.35228。

```powershell
.\build_windows.ps1 -WithModules
.\tools\verify.ps1 -InitialState -DirectSolution
```

验收结果：45 个普通独立目标、1 个模块参考目标均通过，CTest 46/46，无 SKIP。
根目录 VS 解决方案按版本分组，包含 45 个独立项目；模块由 CMake 单独构建。
TODO 初始状态应返回 PENDING，模块空题初始检查应失败。

填写答案后使用 `.\tools\verify.ps1`，不要再传 `-InitialState`。
练习答案用对应题目程序的 `--exercise` 检查；参考检查验证的是 demo。
其他操作系统与编译器尚未实测。

## 2026-11-24：解决方案文件夹加载修复

`UpgradeLog3.htm` 的五条错误均来自版本分组：`66a26720-...` 无法作为 `.sln` 项目类型加载，45 个 C++ 项目未报错。
通过 VS 自动化接口创建并保存原生分组，确认 `.sln` 中的文件夹类型为 `2150E333-8FDC-42A3-9474-1A3956D46DE8`。
生成器与根目录解决方案均已修正。同时备份并重置 v17、v18 的 `.suo`，清除先前记录的分组加载失败状态。
备份保留在原目录，文件名为 `.suo.before-folder-fix-*`。

本次通过实际加载接口检查，不以编译成功替代分组加载验证：VS2022、VS2026 均返回 5 个 `SolutionFolder`，分别包含 13、7、10、9、6 个已加载子项目，总计 45 个。

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\tools\verify_vs_loading.ps1 -Version 17.0
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\tools\verify_vs_loading.ps1 -Version 18.0
```

核验记录：`build-direct-vs/folder-probe-17.0/loading-result.txt` 与 `folder-probe-18.0/loading-result.txt`。
