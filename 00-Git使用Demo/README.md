# Git 使用 Demo：从入门到熟练

这套练习把 Git 命令放进一个**本地沙盒仓库**里练。启动脚本会在忽略的 `.build/git-learning/` 下创建工作仓库和本地 bare remote，只给练习仓库设置虚拟用户名，不改全局 Git 配置，也不会连接 GitHub。

需要 Git 2.30+ 和 PowerShell。从 `Qt-Learning` 根目录启动：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\00-Git使用Demo\tools\Start-GitPractice.ps1
```

脚本会打印工作目录。复制它给出的 `Set-Location` 命令后，按 [进阶练习路线](docs/进阶练习路线.md) 从 00 开始练。所有 `reset --hard`、`clean`、rebase 和冲突实验都只在沙盒里做。

练完后，你应该能独立完成一个小的 Git 协作循环：建分支、改文件、查看 diff、提交、推到本地 remote、解决冲突、review 后合并，并在误操作时用 reflog 找回提交。
