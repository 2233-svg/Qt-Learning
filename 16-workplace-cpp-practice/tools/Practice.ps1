param(
    [ValidatePattern('^(all|0[1-5])$')][string]$Lesson = 'all',
    [ValidateSet('Debug', 'Release')][string]$Configuration = 'Debug',
    [switch]$Run,
    [switch]$Test,
    [switch]$Reproduce
)
$ErrorActionPreference = 'Stop'
if ($Reproduce -and ($Lesson -ne '01' -or -not $Run)) {
    throw '-Reproduce requires -Lesson 01 -Run; that mode intentionally exits with code 2.'
}
$moduleRoot = Split-Path -Parent $PSScriptRoot
$repoRoot = Split-Path -Parent $moduleRoot
$build = Join-Path $repoRoot ".build/numbered/workplace/$Configuration"
$generator = ''
if ($env:OS -eq 'Windows_NT') {
    $vswhere = Join-Path ${env:ProgramFiles(x86)} 'Microsoft Visual Studio/Installer/vswhere.exe'
    if (Test-Path -LiteralPath $vswhere) {
        $installations = @(& $vswhere -latest -products '*' -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -format json | ConvertFrom-Json)
        if ($installations.Count) {
            $major = [int]$installations[0].installationVersion.Split('.')[0]
            if ($major -eq 17) { $generator = 'Visual Studio 17 2022' }
            elseif ($major -eq 18) { $generator = 'Visual Studio 18 2026' }
        }
    }
    if (-not $generator) { throw 'Visual Studio C++ workload is required for this helper. See manual CMake commands in README.md.' }
}
$cache = Join-Path $build 'CMakeCache.txt'
if ($generator -and (Test-Path -LiteralPath $cache)) {
    $cached = Select-String -LiteralPath $cache -Pattern '^CMAKE_GENERATOR:INTERNAL=(.*)$' | Select-Object -First 1
    if ($cached -and $cached.Matches[0].Groups[1].Value -ne $generator) {
        $build += '-' + ($generator -replace '[^A-Za-z0-9._-]+', '-')
    }
}
$configure = @('-S', $moduleRoot, '-B', $build)
if ($generator) { $configure += @('-G', $generator, '-A', 'x64') }
else { $configure += "-DCMAKE_BUILD_TYPE=$Configuration" }
Write-Host "Build directory: $build"
& cmake @configure
if ($LASTEXITCODE -ne 0) { throw 'Configuration failed.' }
$targets = @{'01'='work01_triage'; '02'='work02_regression'; '03'='work03_logging'; '04'='work04_retry'}
$selected = if ($Lesson -eq 'all') { @('01','02','03','04','05') } else { @($Lesson) }
if ($Lesson -ne '05') {
    $buildArgs = @('--build', $build, '--config', $Configuration, '--parallel', '2')
    if ($Lesson -ne 'all') { $buildArgs += @('--target', $targets[$Lesson]) }
    & cmake @buildArgs
    if ($LASTEXITCODE -ne 0) { throw 'Build failed; no old executable will be launched.' }
}
$pythonPath = [System.IO.File]::ReadAllText((Join-Path $build 'workplace-python.txt')).Trim()
if ($Lesson -eq '05' -and -not $pythonPath) { throw 'Lesson 05 requires Python 3.9+ with standard-library sqlite3.' }
if ($Test) {
    $testArgs = @('--test-dir', $build, '-C', $Configuration, '--output-on-failure')
    if ($Lesson -ne 'all') { $testArgs += @('-R', ('^work' + $Lesson + '_')) }
    & ctest @testArgs
    if ($LASTEXITCODE -ne 0) { throw 'CTest failed.' }
}
if ($Run) {
    foreach ($id in $selected) {
        if ($id -eq '05') {
            if (-not $pythonPath) { Write-Host 'SKIP SQL: Python 3.9+ not available.'; continue }
            & $pythonPath (Join-Path $moduleRoot '05-sql-and-transactions/sql_practice.py')
            if ($LASTEXITCODE -ne 0) { throw 'SQL lesson failed.' }
            continue
        }
        $extension = if ($env:OS -eq 'Windows_NT') { '.exe' } else { '' }
        $exe = Join-Path $build "$Configuration/$($targets[$id])$extension"
        if (-not (Test-Path -LiteralPath $exe)) { $exe = Join-Path $build "$($targets[$id])$extension" }
        Write-Host "Run: $exe"
        if ($Reproduce) {
            & $exe --bug
            if ($LASTEXITCODE -ne 2) { throw 'Expected reproduction code 2 was not observed.' }
            Write-Host 'Expected failure reproduced: E_RANGE / exit 2.'
        } else {
            & $exe
            if ($LASTEXITCODE -ne 0) { throw "Lesson $id failed." }
        }
    }
}
if (-not $Run -and -not $Test) { Write-Host 'Build complete. Use -Run for lesson output, -Test for checks.' }
