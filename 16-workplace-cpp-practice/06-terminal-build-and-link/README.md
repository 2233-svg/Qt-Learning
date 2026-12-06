# 06 终端、构建与链接排错

你此前遇到的“改了却没输出”，很适合做日常操作练习：先确认终端、目录、构建缓存、目标、配置、参数和可执行文件路径一致，再去改代码。

## 先分清三套状态

| 状态 | 查看什么 | 常见误会 |
|---|---|---|
| 终端 | CMD 还是 PowerShell；当前目录、PATH、环境变量、退出码 | CMD 不支持 Set-Location；脚本子进程结束不会永久把父终端切成 PowerShell |
| 构建 | CMakeCache 的源码目录、生成器、工具链、Debug/Release、目标 | IDE out/build、手工 build、仓库 .build 是不同缓存，不能只看最后一个文件夹都叫 Debug |
| 运行 | exe 绝对路径、修改时间、参数、进程工作目录、实际输入 | --demo 与 --exercise 调用不同实现；构建不等于启动；相对文件路径属于进程工作目录 |

在本模块根目录执行以下只读诊断；如果未构建，先按 README 跑一次 Practice.ps1：

```powershell
# 当前在哪；成功时打印当前目录。
Get-Location
# 哪个 cmake 将被执行；同名工具多份安装时能看到 PATH 的选择。
Get-Command cmake
# 打印当前模块的构建来源、生成器和编译器，以及指定 exe 的时间和 SHA256；不会运行或重编程序。
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\Diagnose-Build.ps1 -BuildDir ..\.build\numbered\workplace\Debug -ExePath ..\.build\numbered\workplace\Debug\Debug\work01_triage.exe -SourcePath .\01-debugging-and-triage\main.cpp
```

如果脚本打印了其他 Build directory，要把示例路径替换为它；Ninja 的 exe 往往直接在构建目录，而 VS 有额外的配置子目录。哈希和时间戳用于识别产物，不单独证明源码已经编译进去；改一句明确的版本输出后重编并实际运行更容易核对。

## 构建失败按哪一层看

| 错误阶段 | 典型症状 | 第一个检查点 |
|---|---|---|
| 配置 | 找不到 Qt、编译器、生成器不匹配 | Kit/ABI、CMAKE_PREFIX_PATH、cache 中旧工具链；换工具链用新目录 |
| 编译 | 语法、类型不匹配、找不到头文件 | 第一条真正的错误、目标的 include 依赖、MSVC/Windows SDK 环境 |
| 链接 | unresolved external、multiple definition | 函数声明/定义是否一致、实现文件是否加入 target、库是否链接、extern C/ABI/架构 |
| 加载 | 找不到 DLL、Qt platform plugin | 依赖是否随包部署，Qt kit 是否匹配，插件目录与加载诊断 |
| 运行 | PENDING、FAIL、错误输入、旧输出 | exe 与参数、磁盘输入、工作目录、配置优先级；再看调用栈 |

普通 PowerShell 调 Visual Studio 生成器可由 MSBuild 准备工具环境；Ninja+MSVC 通常需要 Developer PowerShell/VS 开发者环境。不要靠把几十个固定头文件路径手工塞进项目来修 windows.h 找不到。头文件改动通常会触发依赖重编；ninja: no work to do 表示构建工具认为无需更新，不能说明你运行的另一个目录里的 exe 是新的。

## 每天会用到的搜索与自动化

```powershell
# 已安装 ripgrep 时，列出 C++ 文件路径；匹配文件会输出，没有匹配时退出码为 1。
rg --files -g '*.cpp'
# 搜索错误标识及行号，快速从日志关联回源码；找不到时无输出且退出码为 1。
rg -n 'E_RANGE' .
# 为脚本接下来处理的文件计算摘要；不会改变文件。
Get-FileHash -LiteralPath .\01-debugging-and-triage\main.cpp -Algorithm SHA256
```

没有 rg 时用 VS 全局查找或 PowerShell 的 Get-ChildItem/Select-String。先搜索定义、所有引用和相关测试，别只修改第一个命中。写脚本时路径要加引号，文件操作优先 LiteralPath，调用程序参数用数组；复制诊断命令时检查它是只读、写入还是删除操作。不要把 JSON 字符串转义当成 shell 转义。

练习：同一源码配置两套构建目录，在输出加一个可辨识版本，确认只重编 A 不会更新 B。再把运行工作目录换到另一个地方，检查程序是否误读相对数据文件；真实程序应明确参数路径或从自身资源/用户数据目录定位。
