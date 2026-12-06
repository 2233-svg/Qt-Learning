param(
    [ValidatePattern('^(all|0[1-9]|1[0-4])$')][string]$Lesson = 'all',
    [ValidateSet('Debug', 'Release')][string]$Configuration = 'Debug',
    [switch]$Run,
    [switch]$Test,
    [switch]$ShowAssembly,
    [switch]$List,
    [ValidateRange(1, 64)][int]$Jobs = 2
)

$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path -Parent $PSScriptRoot
$repoRoot = Split-Path -Parent $projectRoot
$lessons = Get-Content -LiteralPath (Join-Path $projectRoot 'lessons.json') -Raw -Encoding UTF8 | ConvertFrom-Json
if ($List) {
    $lessons | Format-Table id, target, title -AutoSize
    return
}
if ($ShowAssembly -and $Lesson -notin @('10', '11', '12', '13', '14')) {
    throw '-ShowAssembly requires -Lesson 10, 11, 12, 13 or 14.'
}
foreach ($tool in @('cmake', 'ctest')) {
    if (-not (Get-Command $tool -ErrorAction SilentlyContinue)) { throw "$tool not found. Install CMake and restart the terminal." }
}

$generator = ''
$vsInstallPath = ''
if ($env:OS -eq 'Windows_NT') {
    $vswhere = Join-Path ${env:ProgramFiles(x86)} 'Microsoft Visual Studio/Installer/vswhere.exe'
    if (Test-Path -LiteralPath $vswhere) {
        $installations = @(& $vswhere -latest -products '*' -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -format json | ConvertFrom-Json)
        if ($installations.Count) {
            $vsInstallPath = $installations[0].installationPath
            $major = [int]$installations[0].installationVersion.Split('.')[0]
            if ($major -eq 17) { $generator = 'Visual Studio 17 2022' }
            elseif ($major -eq 18) { $generator = 'Visual Studio 18 2026' }
        }
    }
    if (-not $generator) { throw 'Install Visual Studio 2022/2026 with Desktop development with C++, or use the manual CMake commands.' }
}

# Match the root tools/build.ps1 layout. Do not overwrite a different generator's cache.
$buildBase = Join-Path $repoRoot '.build/numbered/architecture'
$build = Join-Path $buildBase $Configuration
$cache = Join-Path $build 'CMakeCache.txt'
if ($generator -and (Test-Path -LiteralPath $cache)) {
    $previous = Select-String -LiteralPath $cache -Pattern '^CMAKE_GENERATOR:INTERNAL=(.*)$' | Select-Object -First 1
    if ($previous -and $previous.Matches[0].Groups[1].Value -ne $generator) {
        $suffix = $generator -replace '[^A-Za-z0-9._-]+', '-'
        $build = Join-Path $buildBase "$Configuration-$suffix"
    }
}
$configureArgs = @('-S', $projectRoot, '-B', $build)
if ($generator) { $configureArgs += @('-G', $generator, '-A', 'x64') }
else { $configureArgs += "-DCMAKE_BUILD_TYPE=$Configuration" }
Write-Host "Build directory: $build"
& cmake @configureArgs
if ($LASTEXITCODE -ne 0) { throw 'CMake configuration failed.' }
$available = @(Get-Content -LiteralPath (Join-Path $build 'available-targets.txt'))
$selected = if ($Lesson -eq 'all') { @($lessons | Where-Object { $_.target -in $available }) }
            else { @($lessons | Where-Object { $_.id -eq $Lesson }) }
foreach ($item in $selected) {
    if ($item.target -notin $available) { throw "Lesson $Lesson requires Windows x64 MSVC/MASM or Linux x86-64 GCC/Clang, with ARCH_BUILD_NATIVE_ASM=ON. See the native assembly section in README.md." }
}
$buildArgs = @('--build', $build, '--config', $Configuration, '--parallel', $Jobs)
if ($Lesson -ne 'all') { $buildArgs += @('--target', $selected[0].target) }
& cmake @buildArgs
if ($LASTEXITCODE -ne 0) { throw 'Build failed; old executables will not be launched.' }

if ($Test) {
    $testArgs = @('--test-dir', $build, '-C', $Configuration, '--output-on-failure')
    if ($Lesson -ne 'all') { $testArgs += @('-R', ('^' + [regex]::Escape($selected[0].target) + '$')) }
    & ctest @testArgs
    if ($LASTEXITCODE -ne 0) { throw 'CTest failed.' }
}
if ($Run) {
    foreach ($item in $selected) {
        $extension = if ($env:OS -eq 'Windows_NT') { '.exe' } else { '' }
        $exe = Join-Path $build "$Configuration/$($item.target)$extension"
        if (-not (Test-Path -LiteralPath $exe)) { $exe = Join-Path $build "$($item.target)$extension" }
        if (-not (Test-Path -LiteralPath $exe)) { throw "Executable not found: $exe" }
        Write-Host "Run: $exe"
        & $exe
        if ($LASTEXITCODE -eq 77) { Write-Host "Lesson $($item.id) skipped on this platform." }
        elseif ($LASTEXITCODE -ne 0) { throw "Lesson $($item.id) failed." }
    }
}
if ($ShowAssembly) {
    if ($Lesson -eq '14') {
        $listingRoot = Join-Path $build "listing/$Configuration"
        $files = @(Get-ChildItem -LiteralPath $listingRoot -File | Where-Object { $_.Extension -in @('.asm', '.s') })
        foreach ($file in $files) {
            Write-Host "Listing: $($file.FullName)"
            Get-Content -LiteralPath $file.FullName -Encoding UTF8
        }
    } elseif ($env:OS -eq 'Windows_NT') {
        $object = Get-ChildItem -LiteralPath $build -Recurse -File -Filter 'windows_x64*.obj' |
            Where-Object { $_.FullName -like "*$($selected[0].target)_impl.dir*$Configuration*" } |
            Select-Object -First 1
        if (-not $object) { throw 'Assembly object not found in the selected build/configuration.' }
        $toolVersion = Get-ChildItem -LiteralPath (Join-Path $vsInstallPath 'VC/Tools/MSVC') -Directory |
            Sort-Object { [version]$_.Name } -Descending | Select-Object -First 1
        $dumpbin = Join-Path $toolVersion.FullName 'bin/Hostx64/x64/dumpbin.exe'
        Write-Host "Disassemble: $($object.FullName)"
        & $dumpbin /DISASM $object.FullName
        if ($LASTEXITCODE -ne 0) { throw 'dumpbin failed.' }
    } else {
        $object = Get-ChildItem -LiteralPath $build -Recurse -File -Filter 'linux_x64.S.o' |
            Where-Object { $_.FullName -like "*$($selected[0].target)_impl.dir*" } | Select-Object -First 1
        if (-not $object -or -not (Get-Command objdump -ErrorAction SilentlyContinue)) { throw 'Install objdump and build the selected assembly lesson first.' }
        & objdump -d -Mintel $object.FullName
        if ($LASTEXITCODE -ne 0) { throw 'objdump failed.' }
    }
}
if (-not $Run -and -not $Test -and -not $ShowAssembly) {
    Write-Host 'Build complete. Add -Run to see the actual lesson output, or -Test to run CTest.'
}
