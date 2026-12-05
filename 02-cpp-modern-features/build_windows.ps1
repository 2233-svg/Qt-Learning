param(
    [ValidateSet('Debug','Release')][string]$Configuration = 'Release',
    [switch]$SkipCpp23,
    [switch]$WithModules
)
$ErrorActionPreference = 'Stop'
$projectRoot = $PSScriptRoot
$vswhere = Join-Path ${env:ProgramFiles(x86)} 'Microsoft Visual Studio\Installer\vswhere.exe'
if (-not (Test-Path -LiteralPath $vswhere)) { throw 'vswhere.exe not found; install Visual Studio C++ workload.' }
$vsInstallations = & $vswhere -products '*' -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -format json | ConvertFrom-Json
if (-not $vsInstallations) { throw 'No Visual Studio C++ toolchain found.' }
# 优先使用 VS2022，兼容现有 v143 解决方案。
$selected = $vsInstallations | Sort-Object { if ($_.installationVersion -like '17.*') { 0 } else { 1 } } | Select-Object -First 1
$major = [int]($selected.installationVersion.Split('.')[0])
$generator = switch ($major) { 17 { 'Visual Studio 17 2022' } 18 { 'Visual Studio 18 2026' } default { throw 'Unsupported VS generator; use CMake manually.' } }
$extraGeneratorArgs = @()
if ($selected.installationPath) { $extraGeneratorArgs += "-DCMAKE_GENERATOR_INSTANCE=$($selected.installationPath)" }
$buildPath = Join-Path $projectRoot 'build-practice'
$cpp23 = if ($SkipCpp23) { 'OFF' } else { 'ON' }
$modules = if ($WithModules) { 'ON' } else { 'OFF' }
& cmake -S $projectRoot -B $buildPath -G $generator -A x64 @extraGeneratorArgs "-DBUILD_CPP23=$cpp23" "-DBUILD_MODULES=$modules"
if ($LASTEXITCODE -ne 0) { throw 'CMake configuration failed.' }
& cmake --build $buildPath --config $Configuration --parallel 2
if ($LASTEXITCODE -ne 0) { throw 'Build failed.' }
& ctest --test-dir $buildPath -C $Configuration --output-on-failure
if ($LASTEXITCODE -ne 0) { throw 'Reference checks failed.' }
Write-Host "Ready: $buildPath\$Configuration\cpp11_01_auto_decltype.exe"
