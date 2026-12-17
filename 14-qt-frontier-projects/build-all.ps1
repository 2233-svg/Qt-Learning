param(
    [string]$QtPrefix = $env:QT_CMAKE_PREFIX,
    [string]$BuildRoot = (Join-Path $PSScriptRoot '.build'),
    [string]$CxxCompiler = $env:CXX,
    [string]$NinjaPath
)
$ErrorActionPreference = 'Stop'
if (-not $QtPrefix) {
    throw '请通过 -QtPrefix 或 QT_CMAKE_PREFIX 指定 ABI 匹配的 Qt 6 Kit。'
}
$qtBin = Join-Path $QtPrefix 'bin'
if (Test-Path -LiteralPath $qtBin) { $env:PATH = "$qtBin;$env:PATH" }
if ($CxxCompiler) {
    $compilerBin = Split-Path -Parent $CxxCompiler
    if (Test-Path -LiteralPath $compilerBin) { $env:PATH = "$compilerBin;$env:PATH" }
}
if ($NinjaPath) {
    $ninjaBin = Split-Path -Parent $NinjaPath
    if (Test-Path -LiteralPath $ninjaBin) { $env:PATH = "$ninjaBin;$env:PATH" }
}
$projects = @('01-edge-observatory', '02-local-knowledge-vault', '03-agent-workbench', '04-price-monitor')
foreach ($project in $projects) {
    $source = Join-Path $PSScriptRoot $project
    $build = Join-Path $BuildRoot $project
    $configureArgs = @('-S', $source, '-B', $build, '-G', 'Ninja', "-DCMAKE_PREFIX_PATH=$QtPrefix", '-DCMAKE_BUILD_TYPE=Release')
    if ($CxxCompiler) { $configureArgs += "-DCMAKE_CXX_COMPILER=$CxxCompiler" }
    if ($NinjaPath) { $configureArgs += "-DCMAKE_MAKE_PROGRAM=$NinjaPath" }
    & cmake @configureArgs
    if ($LASTEXITCODE -ne 0) { throw "CMake configure failed: $project" }
    cmake --build $build --parallel
    if ($LASTEXITCODE -ne 0) { throw "Build failed: $project" }
    ctest --test-dir $build --output-on-failure
    if ($LASTEXITCODE -ne 0) { throw "CTest failed: $project" }
}
Write-Host "All project builds and tests passed."
