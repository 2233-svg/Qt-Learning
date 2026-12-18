param(
    [string]$QtPrefix = '',
    [string]$BuildRoot = (Join-Path $PSScriptRoot '.build'),
    [string]$CxxCompiler = $env:CXX,
    [string]$NinjaPath,
    [string]$Generator = '',
    [ValidateSet('Debug', 'Release')][string]$Configuration = 'Release',
    [ValidateRange(1,64)][int]$Jobs = 2
)

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path $PSScriptRoot -Parent
$sharedBuildScript = Join-Path $repoRoot 'tools/build.ps1'
$projects = @('edge-observatory', 'local-knowledge-vault', 'agent-workbench', 'price-monitor')

$buildArguments = @{
    Project = $projects
    BuildRoot = $BuildRoot
    Generator = $Generator
    Configuration = $Configuration
    Jobs = $Jobs
}
if ($QtPrefix) {
    $buildArguments.QtPrefix = $QtPrefix
}
if ($CxxCompiler) {
    $buildArguments.CxxCompiler = $CxxCompiler
}
if ($NinjaPath) {
    $buildArguments.NinjaPath = $NinjaPath
}

& $sharedBuildScript @buildArguments
