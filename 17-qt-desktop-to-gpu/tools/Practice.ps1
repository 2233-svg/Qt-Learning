param(
    [ValidatePattern('^(all|0[1-8])$')][string]$Lesson = '01',
    [ValidateSet('Debug', 'Release')][string]$Configuration = 'Debug',
    [switch]$List,
    [switch]$WithQt,
    [switch]$Run,
    [switch]$Test,
    [switch]$Smoke,
    [switch]$Server,
    [string]$Snapshot = '',
    [string]$QtPrefix = $env:QT_CMAKE_PREFIX,
    [string]$Compiler = '',
    [string]$Ninja = '',
    [string]$VulkanHeaders = '',
    [switch]$FetchVulkanHeaders,
    [switch]$GpuTests,
    [ValidateRange(1,32)][int]$Jobs = 2
)
$ErrorActionPreference = 'Stop'
$moduleRoot = Split-Path -Parent $PSScriptRoot
$repoRoot = Split-Path -Parent $moduleRoot
$lessons = ConvertFrom-Json -InputObject (Get-Content -LiteralPath (Join-Path $moduleRoot 'lessons.json') -Raw -Encoding UTF8)
if ($List) { $lessons | Format-Table id,title,requires,target -AutoSize; return }
if ($Smoke) {
    if ($Lesson -notin @('07','08')) { throw '-Smoke is for lesson 07 or 08.' }
    $Run = $true
}
if ($Server) {
    if ($Lesson -ne '03') { throw '-Server is for lesson 03.' }
    $Run = $true
}
if ($Snapshot) {
    if ($Lesson -notin @('01','07','08')) { throw '-Snapshot is for lesson 01, 07 or 08.' }
    $Run = $true
}
if ($Lesson -eq 'all' -and $Run) { throw 'Choose one lesson with -Run. Use -Lesson all -Test for the suite.' }
foreach ($tool in @('cmake','ctest')) {
    if (-not (Get-Command $tool -ErrorAction SilentlyContinue)) { throw "$tool is missing. Install CMake and restart the terminal." }
}
$needsQt = $WithQt -or ($Lesson -ne 'all' -and ($lessons | Where-Object id -eq $Lesson).requires -ne 'core')
$generator = ''
$qtBin = ''
$configureExtra = @()
$buildName = $Configuration
if ($needsQt) {
    if (-not $QtPrefix) {
        $candidates = @()
        $qmake = Get-Command qmake6,qmake -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($qmake) {
            $fromPath = (& $qmake.Source -query QT_INSTALL_PREFIX | Out-String).Trim()
            if ($LASTEXITCODE -eq 0) { $candidates += $fromPath }
        }
        # Inspect only conventional version/kit levels, never recurse across an entire drive.
        foreach ($drive in @(Get-PSDrive -PSProvider FileSystem)) {
            foreach ($relative in @('Qt','QTforGui/qt')) {
                $qtRoot = Join-Path $drive.Root $relative
                if (-not (Test-Path -LiteralPath $qtRoot)) { continue }
                foreach ($version in @(Get-ChildItem -LiteralPath $qtRoot -Directory -ErrorAction SilentlyContinue)) {
                    foreach ($kit in @(Get-ChildItem -LiteralPath $version.FullName -Directory -ErrorAction SilentlyContinue)) {
                        if (Test-Path -LiteralPath (Join-Path $kit.FullName 'lib/cmake/Qt6/Qt6Config.cmake')) { $candidates += $kit.FullName }
                    }
                }
            }
        }
        $candidates = @($candidates | ForEach-Object { [IO.Path]::GetFullPath($_) } | Sort-Object -Unique)
        if ($candidates.Count -ne 1) { throw "Use -QtPrefix <kit directory>. Found $($candidates.Count) candidates: $($candidates -join ', ')" }
        $QtPrefix = $candidates[0]
    }
    $QtPrefix = (Resolve-Path -LiteralPath $QtPrefix).Path
    if (-not (Test-Path -LiteralPath (Join-Path $QtPrefix 'lib/cmake/Qt6/Qt6Config.cmake'))) { throw 'QtPrefix must be the kit directory containing lib/cmake/Qt6.' }
    $kitName = Split-Path -Leaf $QtPrefix
    $versionRoot = Split-Path -Parent $QtPrefix
    $versionName = Split-Path -Leaf $versionRoot
    $qtRoot = Split-Path -Parent $versionRoot
    $qtBin = Join-Path $QtPrefix 'bin'
    $buildName = "$Configuration-qt-$versionName-$kitName" -replace '[^A-Za-z0-9._-]', '_'
    $configureExtra += @('-DCOURSE_WITH_QT=ON', "-DCMAKE_PREFIX_PATH=$QtPrefix")
    if ($kitName -like 'mingw*') {
        $generator = 'Ninja'
        if (-not $Compiler) {
            $compilers = @(Get-ChildItem -Path (Join-Path $qtRoot 'Tools/mingw*_64/bin/g++.exe') -ErrorAction SilentlyContinue)
            if ($compilers.Count -ne 1) { throw 'Multiple/no MinGW toolchains. Pass -Compiler with the g++.exe belonging to this Qt kit.' }
            $Compiler = $compilers[0].FullName
        }
        $Compiler = (Resolve-Path -LiteralPath $Compiler).Path
        if (-not $Ninja) { $Ninja = Join-Path $qtRoot 'Tools/Ninja/ninja.exe' }
        if (-not (Test-Path -LiteralPath $Ninja)) {
            $ninjaCommand = Get-Command ninja -ErrorAction SilentlyContinue
            if (-not $ninjaCommand) { throw 'Pass -Ninja <ninja.exe> or install Ninja.' }
            $Ninja = $ninjaCommand.Source
        }
        $configureExtra += @("-DCMAKE_CXX_COMPILER=$Compiler", "-DCMAKE_MAKE_PROGRAM=$Ninja")
        $env:PATH = "$qtBin;$(Split-Path -Parent $Compiler);$env:PATH"
    } elseif ($kitName -like 'msvc*') {
        $env:PATH = "$qtBin;$env:PATH"
    } else { throw 'This Windows helper supports mingw*_64 or msvc*_64 kits. Other platforms: use manual CMake commands.' }
} else { $configureExtra += '-DCOURSE_WITH_QT=OFF' }
if (-not $generator -and $env:OS -eq 'Windows_NT') {
    $vswhere = Join-Path ${env:ProgramFiles(x86)} 'Microsoft Visual Studio/Installer/vswhere.exe'
    if (Test-Path -LiteralPath $vswhere) {
        $installations = @(& $vswhere -latest -products '*' -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -format json | ConvertFrom-Json)
        if ($installations.Count) {
            switch ([int]$installations[0].installationVersion.Split('.')[0]) {
                17 { $generator = 'Visual Studio 17 2022' }
                18 { $generator = 'Visual Studio 18 2026' }
            }
        }
    }
    if (-not $generator) { throw 'Install the Visual Studio C++ workload, or use a matching MinGW Qt kit.' }
}
$build = Join-Path $repoRoot ".build/numbered/specialization/$buildName"
$configure = @('-S', $moduleRoot, '-B', $build) + $configureExtra
if ($generator) { $configure += @('-G', $generator) }
if ($generator -like 'Visual Studio*') { $configure += @('-A','x64') }
else { $configure += "-DCMAKE_BUILD_TYPE=$Configuration" }
$useGpuTests = $GpuTests -or ($Test -and $Lesson -in @('07','08'))
$configure += '-DCOURSE_GPU_TESTS=' + @{$true='ON';$false='OFF'}[[bool]$useGpuTests]
$configure += '-DCOURSE_FETCH_VULKAN_HEADERS=' + @{$true='ON';$false='OFF'}[[bool]$FetchVulkanHeaders]
# Explicit empty values clear an old cache setting; downloaded headers remain ignored build artifacts.
$configure += "-DCOURSE_VULKAN_HEADERS=$VulkanHeaders"
Write-Host "Configuration: $Configuration | Qt: $needsQt"
Write-Host "Build directory: $build"
& cmake @configure
if ($LASTEXITCODE -ne 0) { throw 'CMake configuration failed.' }
$available = @(Get-Content -LiteralPath (Join-Path $build 'course-targets.txt') | Where-Object { $_ })
$selected = @($lessons | Where-Object { ($Lesson -eq 'all' -or $_.id -eq $Lesson) -and $_.target -in $available })
if (-not $selected.Count) { throw "Lesson $Lesson is unavailable. For 08 install Vulkan headers or use -FetchVulkanHeaders; Qt qsb is also required." }
if ($Lesson -eq 'all') {
    foreach ($missing in @($lessons | Where-Object { $_.target -notin $available })) { Write-Host "UNAVAILABLE $($missing.id): $($missing.title)" }
}
$buildArgs = @('--build', $build, '--config', $Configuration, '--parallel', "$Jobs")
if ($Lesson -ne 'all') { $buildArgs += @('--target', $selected[0].target) }
& cmake @buildArgs
if ($LASTEXITCODE -ne 0) { throw 'Compilation failed. No executable will be launched.' }
function Get-LessonExecutable([string]$target) {
    $extension = if ($env:OS -eq 'Windows_NT') { '.exe' } else { '' }
    $exe = Join-Path $build "$Configuration/$target$extension"
    if (-not (Test-Path -LiteralPath $exe)) { $exe = Join-Path $build "$target$extension" }
    if (-not (Test-Path -LiteralPath $exe)) { throw "Executable missing: $exe" }
    return $exe
}
if ($needsQt -and $env:OS -eq 'Windows_NT') {
    $deploy = Join-Path $qtBin 'windeployqt.exe'
    if (-not (Test-Path -LiteralPath $deploy)) { throw 'Matching windeployqt.exe is missing from Qt/bin.' }
    # All executables share one output directory; deploy sequentially to avoid copying the same DLL concurrently.
    foreach ($item in @($selected | Where-Object requires -ne 'core')) {
        $exe = Get-LessonExecutable $item.target
        $qtRuntime = (Get-Content -LiteralPath (Join-Path $build "course-qt-runtime-$Configuration.txt") -Raw).Trim()
        $qtDebug = $qtRuntime -match '^Qt6Cored\.dll$'
        $mode = if ($qtDebug) { '--debug' } else { '--release' }
        $deployLog = Join-Path $build "deploy-$($item.target).log"
        Write-Host "Deploy $($item.target): application=$Configuration, Qt runtime=$qtRuntime (log: $deployLog)"
        $savedErrorPreference = $ErrorActionPreference
        try {
            $ErrorActionPreference = 'Continue' # Windows PowerShell 5 treats redirected native stderr as ErrorRecord.
            & $deploy $mode --compiler-runtime --no-translations --no-system-d3d-compiler --no-opengl-sw $exe *> $deployLog
            $deployCode = $LASTEXITCODE
        } finally { $ErrorActionPreference = $savedErrorPreference }
        if ($deployCode -ne 0) { Get-Content -LiteralPath $deployLog -Tail 15; throw "Qt deployment failed: $exe" }
        # windeployqt normally selects qwindows only; headless model tests explicitly need offscreen.
        if ($item.id -eq '01') {
            $offscreenName = if ($qtDebug) { 'qoffscreend.dll' } else { 'qoffscreen.dll' }
            $plugin = Join-Path $QtPrefix "plugins/platforms/$offscreenName"
            if (-not (Test-Path -LiteralPath $plugin)) { throw "Offscreen test plugin missing: $plugin" }
            Copy-Item -LiteralPath $plugin -Destination (Join-Path (Split-Path -Parent $exe) "platforms/$offscreenName") -Force
        }
    }
}
if ($Test) {
    $testArgs = @('--test-dir', $build, '-C', $Configuration, '--output-on-failure', '--no-tests=error')
    if ($Lesson -ne 'all') { $testArgs += @('-R', "^path$($Lesson)_") }
    & ctest @testArgs
    if ($LASTEXITCODE -ne 0) { throw 'CTest failed.' }
}
if ($Run) {
    $exe = Get-LessonExecutable $selected[0].target
    $appArgs = @()
    if ($Smoke) { $appArgs += '--smoke' }
    if ($Server) { $appArgs += '--server' }
    if ($Snapshot) {
        $snapshotPath = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($Snapshot)
        New-Item -ItemType Directory -Force -Path (Split-Path -Parent $snapshotPath) | Out-Null
        $appArgs += @('--snapshot', $snapshotPath)
    }
    Write-Host "Run: $exe $($appArgs -join ' ')"
    & $exe @appArgs
    if ($LASTEXITCODE -eq 77) { Write-Host 'SKIP: this graphics environment could not complete the framebuffer check.' }
    elseif ($LASTEXITCODE -ne 0) { throw "Lesson $Lesson exited with $LASTEXITCODE." }
}
if (-not $Run -and -not $Test) { Write-Host 'Build complete. Add -Run for program output or -Test for checks.' }
