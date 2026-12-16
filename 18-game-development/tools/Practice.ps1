param(
    [ValidateSet('all','01','02','03','04','05','06','07')][string]$Lesson = '01',
    [ValidateSet('Debug','Release')][string]$Configuration = 'Debug',
    [switch]$List, [switch]$Run, [switch]$Test, [switch]$WithQt,
    [string]$QtPrefix = $env:QT_CMAKE_PREFIX,
    [string]$Compiler = '', [string]$Ninja = '', [string]$Snapshot = '',
    [ValidateRange(1,32)][int]$Jobs = 4
)
$ErrorActionPreference = 'Stop'
$moduleRoot = Split-Path -Parent $PSScriptRoot
$repoRoot = Split-Path -Parent $moduleRoot
$targets = [ordered]@{'01'='game01_math';'02'='game02_loop';'03'='game03_combat';'04'='game04_path';'05'='game05_sync';'06'='game06_pool';'07'='game07_arena'}
if ($List) { $targets.GetEnumerator() | Format-Table Key,Value; return }
if ($Lesson -eq 'all' -and $Run) { throw 'Use a single lesson with -Run.' }
if ($Snapshot -and $Lesson -ne '07') { throw '-Snapshot requires -Lesson 07.' }
if ($Snapshot) { $Run = $true }
$needsQt = $WithQt -or ($Lesson -eq '07' -and $Run)
$buildName = $Configuration
$configure = @('-S', $moduleRoot, "-DGAME_WITH_QT=$(@{$true='ON';$false='OFF'}[[bool]$needsQt])")
$generator = ''
$savedPath = $env:PATH
try {
    if ($needsQt) {
        if (-not $QtPrefix) {
            $candidates = @()
            foreach ($drive in @(Get-PSDrive -PSProvider FileSystem)) {
                $root = Join-Path $drive.Root 'Qt'
                if (Test-Path -LiteralPath $root) {
                    $candidates += @(Get-ChildItem -Path (Join-Path $root '*/mingw_64/lib/cmake/Qt6/Qt6Config.cmake') -ErrorAction SilentlyContinue)
                }
            }
            if ($candidates.Count -ne 1) { throw 'Pass -QtPrefix <Qt kit directory>; automatic MinGW kit selection was ambiguous or unavailable.' }
            $QtPrefix = $candidates[0].Directory.Parent.Parent.Parent.FullName
        }
        $QtPrefix = (Resolve-Path -LiteralPath $QtPrefix).Path
        if (-not (Test-Path -LiteralPath (Join-Path $QtPrefix 'lib/cmake/Qt6/Qt6Config.cmake'))) { throw 'QtPrefix must contain lib/cmake/Qt6/Qt6Config.cmake.' }
        $kit = Split-Path -Leaf $QtPrefix
        $versionRoot = Split-Path -Parent $QtPrefix
        $qtRoot = Split-Path -Parent $versionRoot
        $qtBin = Join-Path $QtPrefix 'bin'
        $buildName = "$Configuration-qt-$(Split-Path -Leaf $versionRoot)-$kit"
        $configure += "-DCMAKE_PREFIX_PATH=$QtPrefix"
        if ($kit -like 'mingw*') {
            $generator = 'Ninja'
            if (-not $Compiler) {
                $compilers = @(Get-ChildItem -Path (Join-Path $qtRoot 'Tools/mingw*_64/bin/g++.exe'))
                if ($compilers.Count -ne 1) { throw 'Pass -Compiler for the MinGW g++.exe matching this Qt kit.' }
                $Compiler = $compilers[0].FullName
            }
            $Compiler = (Resolve-Path -LiteralPath $Compiler).Path
            if (-not $Ninja) { $Ninja = Join-Path $qtRoot 'Tools/Ninja/ninja.exe' }
            $configure += @("-DCMAKE_CXX_COMPILER=$Compiler", "-DCMAKE_MAKE_PROGRAM=$Ninja")
            $env:PATH = "$qtBin;$(Split-Path -Parent $Compiler);$env:PATH"
        } elseif ($kit -like 'msvc*') { $env:PATH = "$qtBin;$env:PATH" }
        else { throw 'Use a MinGW or MSVC Qt kit in this Windows helper.' }
    }
    if (-not $generator) {
        $vswhere = Join-Path ${env:ProgramFiles(x86)} 'Microsoft Visual Studio/Installer/vswhere.exe'
        $installations = @(& $vswhere -latest -products '*' -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -format json | ConvertFrom-Json)
        if (-not $installations.Count) { throw 'Install the Visual Studio C++ workload or use a MinGW Qt kit.' }
        switch ([int]$installations[0].installationVersion.Split('.')[0]) {
            17 { $generator = 'Visual Studio 17 2022' }
            18 { $generator = 'Visual Studio 18 2026' }
            default { throw 'Use manual CMake commands with your generator.' }
        }
        $configure += @('-A','x64')
    }
    $build = Join-Path $repoRoot ".build/numbered/game/$buildName"
    $configure += @('-B', $build, '-G', $generator, "-DCMAKE_BUILD_TYPE=$Configuration")
    & cmake @configure
    if ($LASTEXITCODE -ne 0) { throw 'Configure failed.' }
    $target = if ($Lesson -eq '07' -and -not $needsQt) { 'game07_rules' } else { $targets[$Lesson] }
    $buildArgs = @('--build', $build, '--config', $Configuration, '--parallel', "$Jobs")
    if ($Lesson -ne 'all') {
        $buildArgs += @('--target', $target)
        if ($Lesson -eq '07' -and $needsQt -and $Test) { $buildArgs += 'game07_rules' }
    }
    & cmake @buildArgs
    if ($LASTEXITCODE -ne 0) { throw 'Build failed.' }
    function Find-Exe([string]$name) {
        foreach ($candidate in @((Join-Path $build "$Configuration/$name.exe"), (Join-Path $build "$name.exe"))) {
            if (Test-Path -LiteralPath $candidate) { return $candidate }
        }
        throw "Missing executable: $name"
    }
    if ($needsQt -and ($Lesson -in @('07','all'))) {
        $exe = Find-Exe 'game07_arena'
        $runtime = (Get-Content -LiteralPath (Join-Path $build "game-qt-runtime-$Configuration.txt") -Raw).Trim()
        $qtDebug = $runtime -eq 'Qt6Cored.dll'
        $mode = if ($qtDebug) { '--debug' } else { '--release' }
        $deploy = Join-Path $qtBin 'windeployqt.exe'
        & $deploy $mode --compiler-runtime --no-translations $exe
        if ($LASTEXITCODE -ne 0) { throw 'Qt deployment failed.' }
        $plugin = if ($qtDebug) { 'qoffscreend.dll' } else { 'qoffscreen.dll' }
        Copy-Item -LiteralPath (Join-Path $QtPrefix "plugins/platforms/$plugin") -Destination (Join-Path (Split-Path -Parent $exe) "platforms/$plugin") -Force
    }
    if ($Test) {
        $testArgs = @('--test-dir', $build, '-C', $Configuration, '--output-on-failure', '--no-tests=error')
        if ($Lesson -ne 'all') { $testArgs += @('-R', "^game$($Lesson)_") }
        & ctest @testArgs
        if ($LASTEXITCODE -ne 0) { throw 'Tests failed.' }
    }
    if ($Run) {
        $exe = Find-Exe $target
        Write-Host "Run: $exe"
        if ($Snapshot) { & $exe --snapshot $Snapshot } else { & $exe }
        if ($LASTEXITCODE -ne 0) { throw 'Program failed.' }
    }
    Write-Host "Build: $build"
} finally { $env:PATH = $savedPath }
