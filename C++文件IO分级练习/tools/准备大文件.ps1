# 为性能题生成固定模式的数据文件；不提供任何 C++ 题目答案。
[CmdletBinding()]
param(
    [ValidateRange(1, 1024)]
    [int]$SizeMiB = 64,
    [switch]$Overwrite
)

$ErrorActionPreference = 'Stop'
$practiceRoot = Split-Path -Parent $PSScriptRoot
$benchmarkDirectory = Join-Path $practiceRoot 'sandbox/22_io_benchmark'
[System.IO.Directory]::CreateDirectory($benchmarkDirectory) | Out-Null
$benchmarkFile = Join-Path $benchmarkDirectory "input_$($SizeMiB)MiB.bin"
$benchmarkMode = [System.IO.FileMode]::CreateNew
if ($Overwrite) { $benchmarkMode = [System.IO.FileMode]::Create }

# 固定 1 MiB 缓冲，字节值重复 0..255。样本不代表所有真实工作负载。
$benchmarkBuffer = New-Object byte[] (1MB)
for ($benchmarkIndex = 0; $benchmarkIndex -lt $benchmarkBuffer.Length; $benchmarkIndex++) {
    $benchmarkBuffer[$benchmarkIndex] = [byte]($benchmarkIndex % 256)
}

$benchmarkStream = $null
try {
    $benchmarkStream = [System.IO.File]::Open(
        $benchmarkFile, $benchmarkMode,
        [System.IO.FileAccess]::Write, [System.IO.FileShare]::None
    )
    for ($benchmarkBlock = 0; $benchmarkBlock -lt $SizeMiB; $benchmarkBlock++) {
        $benchmarkStream.Write($benchmarkBuffer, 0, $benchmarkBuffer.Length)
    }
    $benchmarkStream.Flush()
}
finally {
    if ($null -ne $benchmarkStream) { $benchmarkStream.Dispose() }
}

Write-Host "已生成：$benchmarkFile"
Write-Host "字节数：$([long]$SizeMiB * 1MB)"
Write-Host '若生成中途失败，可能保留未完成文件；检查后显式使用 -Overwrite 重试。'
