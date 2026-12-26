# 18 · 游戏开发练习：C++ 基础到可玩原型，再到 Unreal

从仓库根目录运行 `.\tools\build.ps1 -Practice game -Configuration Debug` 构建本项目的可视化练习。Visual Studio 生成器默认将程序放在 `.build/numbered/practice-game/Debug/Debug/game_practice.exe`。

工作台现有 **13 节**。点「项目实作」可修改 Orbit Arena 的窗口与规则，查看移动、战斗、结算或自由游玩的实际画面。 [课程设计](workbench/课程设计.md)

本模块接在已有 C++ / Qt 基础之后，推荐路线见[游戏开发学习路线](../游戏开发学习路线.md)。目标是把已有语言和工程知识用于游戏场景，再迁移到 Unreal。01–06 是可运行的参考实验，07 是可以操作的 Qt 俯视角射击原型，08 是要由你在 Unreal 编辑器中完成的作品任务书。

## 项目地图

| 顺序 | 练习项目 | 已实现 | 你来补 |
|---|---|---|---|
| [01 游戏数学](01-game-math/README.md) | 角色移动与弹道命中 | Vec2、归一化、点积、线段与圆碰撞 | 视野锥、反射、局部坐标 |
| [02 固定时间步](02-fixed-step/README.md) | 不同帧率下保持同速 | 累加器、60 Hz tick、追帧上限、丢弃时间记录 | 插值显示、输入事件录制 |
| [03 战斗和背包](03-combat-inventory/README.md) | 角色状态和购买事务 | 冷却、伤害、死亡、药品购买与治疗 | 多武器配置、换弹、存档 |
| [04 A* 寻路](04-grid-pathfinding/README.md) | 格子地图路径规划 | 障碍、不可达、最短路与 BFS 对照检查 | 巡逻/追击状态机、可视化 |
| [05 同步实验](05-snapshot-sync/README.md) | 离线快照缓冲 | 重复/乱序拒绝、丢包插值、有界历史 | 延迟队列、真实 UDP、预测校正 |
| [06 对象池](06-object-pool/README.md) | 弹幕对象生命周期 | 固定容量、代数句柄、旧引用拒绝、可选基准 | SoA、接入弹幕、性能报告 |
| [07 Orbit Arena](07-qt-arena/README.md) | 可玩的俯视角原型 | 移动、射击、追击敌人、血量、输赢、暂停与重开 | 接入前面的背包、寻路、对象池 |
| [08 Unreal Arena](08-unreal-arena/README.md) | 引擎迁移作品任务 | 分阶段规格、验收与交付清单 | 在 UE 中实际实现、录屏和打包 |

07 复用 01 的数学/碰撞、02 的时间步、03 的角色战斗规则。04 的 A*、05 的同步、06 的对象池保留为独立实验，尚未接入 07；07 的敌人目前直线追击、子弹保存在 vector 中。01–07 不含外部美术或音频资产，08 不提供预生成 `.uproject` 或 Blueprint。

## 开始运行

核心：CMake 3.21+、C++17 编译器。辅助脚本用于 Windows PowerShell，自动选择 Visual Studio C++ 工具链，默认 Debug；所有产物在仓库 `.build/numbered/game/`。无需下载依赖。下面均从仓库根目录执行：

```powershell
.\18-game-development\tools\Practice.ps1 -List
.\18-game-development\tools\Practice.ps1 -Lesson 01 -Run
.\18-game-development\tools\Practice.ps1 -Lesson all -Test
```

01–06 的普通运行会展示计算结果并执行自检；失败时退出码非零。第三条同时验证不依赖 Qt 的 07 游戏规则，共 7 个 CTest 项。每次改代码后重新运行同一命令即可。脚本被执行策略阻止时，可用 `powershell -NoProfile -ExecutionPolicy Bypass -File` 加脚本路径及参数，仅对该进程生效。

07 窗口另需 Qt 6.5+ Widgets；Windows 的 Qt kit 与编译器 ABI 必须匹配：

```powershell
# 唯一标准安装位置的 MinGW kit 可自动识别；存在多个时明确传 -QtPrefix
.\18-game-development\tools\Practice.ps1 -Lesson 07 -Run
# 把示例路径换成你的实际 Qt kit
.\18-game-development\tools\Practice.ps1 -Lesson all -WithQt -Test -QtPrefix 'C:/Qt/6.11.1/mingw_64'
.\18-game-development\tools\Practice.ps1 -Lesson 07 -Snapshot '.build/game-arena.png'
```

Qt 版共 8 个 CTest 项，包括窗口按键/绘制 smoke。脚本自动部署 DLL 和 offscreen 插件；多个 MinGW 编译器时用 `-Compiler '对应g++.exe'`，必要时用 `-Ninja 'ninja.exe'`。`-Lesson 07 -Test` 默认只验证无界面规则；添加 `-WithQt` 才验证窗口。截图运行自动演示若干 tick 后保存并退出，正常 `-Run` 会持续运行到你关窗口。

鼠标瞄准，按住左键射击；WASD/方向键移动；空格暂停；R 重开。生存 60 秒胜利，血量归零失败。失去窗口焦点自动暂停，重新聚焦后按空格继续。

## 不用脚本时

跨平台核心可用以下命令（Windows 多配置生成器也传 `--config Debug`）：

```powershell
cmake -S 18-game-development -B .build/game-manual -DCMAKE_BUILD_TYPE=Debug
cmake --build .build/game-manual --config Debug
ctest --test-dir .build/game-manual -C Debug --output-on-failure
```

在 Qt Creator 打开本目录 `CMakeLists.txt`，选择匹配的 Kit 并设置 `GAME_WITH_QT=ON`，运行 target `game07_arena`。普通 CMake 则增加 `-DGAME_WITH_QT=ON -DCMAKE_PREFIX_PATH='Qt kit路径'`，并自行部署运行库。不要用不同生成器覆盖同一个 build 目录。

统一构建也已注册核心模块：`tools/build.ps1 -Project game -Configuration Debug`；默认全仓构建会包括它，Qt 窗口仍是可选项。

## 怎么学和验收

先读每节 README，再运行 `main.cpp`，最后沿 `include/game/` 找实现。一个课程目录对应一个实验，可执行文件位于构建目录，不在源码目录。每节“自己完成”都是尚未实现的作业，**CTest 通过仅证明参考行为，没有替你完成作业**。

先做 01 → 02 → 03 → 04 → 07，再补 05/06，并开始 08。记录在[学习进度](学习进度.md)，交付格式见[作品验收表](docs/作品验收表.md)，本机测试的实际范围见[验证记录](docs/验证记录.md)。
