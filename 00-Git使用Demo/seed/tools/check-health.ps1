param()

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path $PSScriptRoot -Parent
$sourcePath = Join-Path $repoRoot 'src/main.cpp'
$source = [System.IO.File]::ReadAllText($sourcePath)

if ($source.Contains('Mini Task Board is ready.')) {
    exit 0
}

exit 1
