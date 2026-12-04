# 20.04 Modules

| 文件 | 用途 |
| --- | --- |
| `demo.ixx` | 完整模块参考实现 |
| `exercise.ixx` | 自己填写 add 和 square |
| `main.cpp` | 导入模块并检查结果 |

```powershell
.\build_windows.ps1 -WithModules
.\build-practice\Release\cpp20_04_modules_demo.exe
```

在本目录 `exercise.ixx` 中填写函数，再从项目根目录构建并运行练习目标：

```powershell
cmake --build build-practice --config Release --target cpp20_04_modules_exercise
.\build-practice\Release\cpp20_04_modules_exercise.exe
```

验收：`add(3,4)==7`、`add(-2,2)==0`、`square(5)==25`、`square(-3)==9`。
初始实现返回 0，因此编译成功但检查失败，填写后应通过。
可尝试在 main.cpp 调用未 export 的 multiply，观察错误后恢复。
两个目标分别编译参考模块与练习模块，互不混用。

模块目标需 CMake 3.28+，以及支持依赖扫描的工具链和生成器（例如 VS2022 或适配的 Ninja）。
根目录手写 VS 解决方案仅收录 45 道普通题目；模块使用构建脚本生成的 `build-practice/cpp_modern_practice.sln`。
