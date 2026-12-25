# Git 使用 Demo：从入门到进阶实战

从仓库根目录运行 `.\tools\build.ps1 -Practice git -Configuration Debug` 构建本项目的可视化练习。Visual Studio 生成器默认将程序放在 `.build/numbered/practice-git/Debug/Debug/git_practice.exe`。

## 在工作台手敲 Git 命令

打开 `git_practice.exe` 后，从左上角下拉框选章节。按顺序手敲示例命令，也可以选中一条示例并点「填入命令」，然后按回车执行。命令按预期退出时会自动勾选对应步骤，也可以手动勾选。切换章节继续使用当前沙盒，保存的勾选进度会随沙盒保留。

右侧每次从当前练习仓库读取最新的分支与提交图、HEAD、分支和标签位置，以及 `git status`。提交图下方的文件变化表将工作区和暂存区分列显示，合并冲突也会标记。

可以先逐条输入下面的命令。观察分支从哪里创建、各次提交把哪个分支向前移动，再看合并如何把两条历史接在一起。

```text
git switch -c feature
git commit --allow-empty -m "第一笔功能提交"
git switch main
git commit --allow-empty -m "主线提交"
git merge --no-edit feature
```

要练习暂存，在左侧小代码区修改 `src/main.cpp` 的输出文字并点「保存代码」。依次输入 `git status`、`git add -- src/main.cpp`、`git restore --staged -- src/main.cpp`，对比同一文件在两列中的变化。再次暂存后输入 `git commit -m "更新程序输出"`，文件从变化表消失，图中新增提交。切换分支或遇到冲突后，代码区会显示当前文件内容。代码区有未保存编辑时会保留编辑，点击「重新读取」可以改看磁盘内容。

命令在 `.build/git-learning/workbench/session-*/work` 执行，`origin` 默认指向同一沙盒里的本地远端，可以直接练习 `git push`。重新打开程序会接着用上次的沙盒。「新建沙盒」可以从初始提交开始。嵌入的输入框每次接受一条 Git 命令，支持单引号或双引号包裹带空格的参数。提交建议明确使用 `-m`，需要 PowerShell 变量、管道或交互式编辑器的步骤在终端完成。

[工作台章节表](workbench/课程设计.md)

## 用 PowerShell 跟练完整路线

这套练习在独立沙盒里学 Git。启动脚本在仓库根目录的 `.build/git-learning/时间戳/` 下创建 `work` 工作仓库和 `remote.git` 本地远端，不改主项目的分支、remote 或全局配置，也不连接 GitHub。`.build/` 已被主项目忽略。

需要 Git 2.30+、Windows PowerShell 5.1 或 PowerShell 7。先看提示符：`PS C:\...>` 是 PowerShell，`C:\...>` 通常是 CMD。教程代码全部使用 PowerShell 语法。

### 第一次启动

如果现在是 CMD，先执行这条命令，进入 PowerShell；成功后提示符会出现 `PS`：

```bat
powershell -NoProfile
```

在 PowerShell 中进入 QtLearning 仓库根目录，再运行下面这条命令。它启动一次 PowerShell 进程执行脚本，临时允许该进程运行脚本，不修改机器执行策略：

```powershell
# 创建一套新的练习仓库；输出初始化、首次提交、推送结果，以及进入目录的命令。
powershell -NoProfile -ExecutionPolicy Bypass -File .\00-git-practice\tools\Start-GitPractice.ps1
```

复制脚本打印的 **PowerShell** 那条 `Set-Location -LiteralPath '实际路径'` 命令并执行。切换目录成功一般没有额外输出，看提示符中的路径是否变成 `...\git-learning\时间戳\work`。

脚本也会打印 CMD 的 `cd /d "实际路径"` 版本；只选符合当前终端的那一条。运行 `powershell -File ...` 不会把原来的 CMD 永久变成 PowerShell。

随后按 [进阶练习路线](docs/进阶练习路线.md) 的 00 → 18 顺序操作。每节都写明起始状态、命令作用和预期结果；写有“可选，不接着执行”的内容不属于主线。整套实验应在同一个 PowerShell 会话里完成，部分后续步骤会使用前面定义的变量。

2026-12-06 已在 Windows PowerShell 5.1 下从新沙盒完整顺序验证主线，见[验证记录](docs/验证记录.md)。原来已练到一半的沙盒可以保留；跟新版教程从头练时，请启动一套新沙盒，避免重复创建分支、标签或克隆目录。

## 修改哪个文件

```text
QtLearning/
  00-git-practice/
    seed/                             模板：启动时复制，不要在这里跟练
    docs/进阶练习路线.md               教程
    tools/Start-GitPractice.ps1        启动器
  .build/git-learning/时间戳/
    work/                             在这里改文件、执行 Git 命令
    remote.git/                       本地远端：不要手动编辑
    collaborator/                     第 09 节创建的“同伴”仓库
```

例如教程要求改 `README.md`，指的是当前沙盒 `work/README.md`。编辑器中的更改要先保存，Git 才能看到。新开一套沙盒不会覆盖之前的练习。

## 没有输出时怎么看

没有输出经常是正常结果。先运行 `git status` 查看状态，别只凭终端是否打印文字判断成功。

| 命令/操作 | 没输出通常表示什么 | 怎样确认 |
|---|---|---|
| `git diff` | 已跟踪文件的工作区与暂存区相同；它不展示未跟踪文件的内容 | `git status --short`，再看 `git diff --cached` |
| `git diff --cached` | 暂存区与最近提交相同，没有待提交变化 | `git status` |
| `git status --short` | 工作区干净；加 `--branch` 后仍会显示分支行 | `git status` 会明确写出 clean |
| `git add`、`git restore`、设置 `git config`、创建标签/普通分支 | 这些命令成功时通常安静完成 | 看 status、配置值、tag/branch 列表 |
| `git diff --check` | 没检查到空白错误或残留冲突标记；不是在运行程序测试 | 紧接着看 `$LASTEXITCODE`，正常为 0 |
| `git fetch`、`git worktree prune`、`git submodule update` | 可能没有更新或清理工作要做 | 看分支图、worktree 列表、submodule 状态 |
| `$变量 = ...` | 结果被存入 PowerShell 变量，没有显示 | 下一行只输入变量名，例如 `$remotePath` |

`$LASTEXITCODE` 用于查看刚刚运行的 Git 等外部程序的退出码。通常 0 是成功；合并冲突、Hook 拒绝提交等实验会明确标出预期的非零退出码。`git diff` 默认即使有差异也可返回 0，不能只看退出码判断有没有修改。

历史或差异进入翻页界面时，空格翻页，按 **Q** 退出。路径、提交编号、日期和分支“领先几条”的具体数字会随你的操作不同，不必与示例逐字一致。
