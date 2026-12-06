param()

$ErrorActionPreference = 'Stop'
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    throw '未找到 Git。请先安装 Git for Windows，再重新打开 PowerShell。'
}

$demoRoot = Split-Path -Parent $PSScriptRoot
$repoRoot = Split-Path -Parent $demoRoot
$sessionName = Get-Date -Format 'yyyyMMdd-HHmmss'
$sessionRoot = Join-Path $repoRoot ".build/git-learning/$sessionName"
$workRoot = Join-Path $sessionRoot 'work'
$remoteRoot = Join-Path $sessionRoot 'remote.git'
$seedRoot = Join-Path $demoRoot 'seed'

if (Test-Path -LiteralPath $sessionRoot) {
    throw "练习目录已存在，为避免覆盖而停止：$sessionRoot"
}

New-Item -ItemType Directory -Force -Path $workRoot | Out-Null
Get-ChildItem -LiteralPath $seedRoot -Force | Copy-Item -Destination $workRoot -Recurse -Force

function Invoke-Git {
    param([string]$WorkingDirectory, [string[]]$GitArgs)
    & git -C $WorkingDirectory @GitArgs
    if ($LASTEXITCODE -ne 0) {
        throw "Git 命令失败：git -C $WorkingDirectory $($GitArgs -join ' ')"
    }
}

Invoke-Git $workRoot @('init', '--initial-branch=main')
Invoke-Git $workRoot @('config', '--local', 'user.name', 'Git 练习者')
Invoke-Git $workRoot @('config', '--local', 'user.email', 'git-learner@example.invalid')
Invoke-Git $workRoot @('config', '--local', 'commit.gpgsign', 'false')
Invoke-Git $workRoot @('add', '.')
Invoke-Git $workRoot @('commit', '-m', '初始化 Git 练习项目')

& git init --bare --initial-branch=main $remoteRoot
if ($LASTEXITCODE -ne 0) { throw '创建本地 bare remote 失败。' }
Invoke-Git $workRoot @('remote', 'add', 'origin', $remoteRoot)
Invoke-Git $workRoot @('push', '--set-upstream', 'origin', 'main')

Write-Host ''
Write-Host 'Git 练习沙盒已准备好，不会更改真实项目或全局 Git 配置。'
Write-Host '下面两条进入目录的命令二选一，不要在 CMD 中输入 Set-Location。'
$powershellWorkRoot = $workRoot.Replace("'", "''")
Write-Host "PowerShell（提示符以 PS 开头）：Set-Location -LiteralPath '$powershellWorkRoot'"
Write-Host "CMD（提示符不带 PS）：cd /d `"$workRoot`""
Write-Host '教程按 PowerShell 编写；如果当前是 CMD，进入目录后再输入 powershell -NoProfile。'
Write-Host "本地远端：$remoteRoot"
Write-Host "下一步阅读：$(Join-Path $demoRoot 'docs/进阶练习路线.md')"
Write-Host '练习时修改 work 内的文件；00-git-practice/seed 是模板，不是练习工作区。'
