param(
    [string[]]$Project = @(),
    [string[]]$Practice = @(),
    [ValidateSet('Debug', 'Release')][string]$Configuration = 'Release',
    [switch]$IncludeGTest,
    [switch]$IncludeQt,
    [string]$QtPrefix = '',
    [string]$BuildRoot = '',
    [string]$CxxCompiler = '',
    [string]$NinjaPath = '',
    [switch]$SkipCpp23,
    [switch]$EnableSanitizers,
    [switch]$WithModules,
    [string]$Generator = '',
    [ValidateRange(1,64)][int]$Jobs = 2
)
$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path $PSScriptRoot -Parent
$buildRoot = if ($BuildRoot) {
    if ([IO.Path]::IsPathRooted($BuildRoot)) { $BuildRoot } else { Join-Path $repoRoot $BuildRoot }
} else {
    Join-Path $repoRoot '.build/numbered'
}
$toolchainConfigPath = Join-Path $PSScriptRoot 'qt-toolchain.json'
if (-not $QtPrefix -and (Test-Path -LiteralPath $toolchainConfigPath)) {
    $toolchainConfig = Get-Content -LiteralPath $toolchainConfigPath -Raw -Encoding UTF8 | ConvertFrom-Json
    $QtPrefix = [string]$toolchainConfig.qtPrefix
}
if (-not $QtPrefix) { $QtPrefix = $env:QT_CMAKE_PREFIX }
if ($QtPrefix -and -not [IO.Path]::IsPathRooted($QtPrefix)) {
    $QtPrefix = [IO.Path]::GetFullPath((Join-Path $repoRoot $QtPrefix))
}
$projectsJson = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'projects.json') -Raw -Encoding UTF8
$projects = ConvertFrom-Json -InputObject $projectsJson
if ($Practice.Count -gt 0) {
    $catalog = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'learning-workbench/catalog.json') -Raw -Encoding UTF8 | ConvertFrom-Json
    $practiceIds = @($Practice | ForEach-Object { $_ -split ',' } | ForEach-Object { $_.Trim() } | Where-Object { $_ })
    foreach ($id in ($practiceIds | Select-Object -Unique)) {
        $course = $catalog | Where-Object id -eq $id | Select-Object -First 1
        if (-not $course) { throw "Unknown practice: $id. See tools/learning-workbench/catalog.json." }
        $projectKey = "practice-$id"
        $projects += [PSCustomObject]@{
            key = $projectKey; path = "$($course.folder)/workbench"; tests = $false; requiresQt = $true
        }
        $Project += $projectKey
    }
}
foreach ($tool in @('cmake', 'ctest')) {
    if (-not (Get-Command $tool -ErrorAction SilentlyContinue)) { throw "$tool missing. Install CMake and restart the terminal." }
}
$cmakeVersionLine = & cmake --version | Select-Object -First 1
if ($cmakeVersionLine -notmatch '(\d+\.\d+\.\d+)') { throw 'Cannot determine CMake version.' }
$cmakeVersion = [version]$Matches[1]
if ($Project.Count -gt 0) {
    $requested = @($Project | ForEach-Object { $_ -split ',' } | ForEach-Object { $_.Trim() } | Where-Object { $_ })
    foreach ($key in $requested) { if ($key -notin $projects.key) { throw "Unknown project: $key. See tools/projects.json." } }
    $selected = @()
    foreach ($item in $projects) { if ($requested -contains [string]$item.key) { $selected += $item } }
} else {
    $selected = @($projects | Where-Object { -not $_.optional -or ($_.optional -eq 'gtest' -and $IncludeGTest) -or ($_.optional -eq 'qt' -and $IncludeQt) })
}
$hasQt = $false
foreach ($item in $selected) {
    if ($item.key -eq 'qt' -or $item.requiresQt) { $hasQt = $true }
}
if ($hasQt -and -not $QtPrefix) {
    throw "Qt path is missing. Edit '$toolchainConfigPath' or pass -QtPrefix."
}
if ($hasQt) {
    $qtConfig = Join-Path $QtPrefix 'lib/cmake/Qt6/Qt6Config.cmake'
    if (-not (Test-Path -LiteralPath $qtConfig)) {
        throw "Qt6Config.cmake was not found under '$QtPrefix'. Set qtPrefix to the Qt kit root directory."
    }
    $qtBin = Join-Path $QtPrefix 'bin'
    $env:PATH = "$qtBin;$env:PATH"
}
$hasWebEngine = $false
foreach ($item in $selected) {
    if ($item.requiresWebEngine) { $hasWebEngine = $true }
}
if ($hasWebEngine) {
    $webEngineConfig = Join-Path $QtPrefix 'lib/cmake/Qt6WebEngineWidgets/Qt6WebEngineWidgetsConfig.cmake'
    if (-not (Test-Path -LiteralPath $webEngineConfig)) {
        throw "Qt WebEngine Widgets is missing from '$QtPrefix'. Install the Qt WebEngine component for this Kit."
    }
}
# Select the newest available MSVC installation; no fixed drive or user name.
if (-not $Generator -and ($CxxCompiler -or $NinjaPath)) { $Generator = 'Ninja' }
if ($env:OS -eq 'Windows_NT' -and -not $Generator) {
    $vswhere = Join-Path ${env:ProgramFiles(x86)} 'Microsoft Visual Studio/Installer/vswhere.exe'
    if (Test-Path -LiteralPath $vswhere) {
        $vsJson = & $vswhere -all -products '*' -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -format json | Out-String
        $vsInstallations = @(ConvertFrom-Json -InputObject $vsJson)
        if ($vsInstallations.Count -gt 0) {
            $availableGenerators = @(& cmake --help | ForEach-Object {
                if ($_ -match '^\s*\*?\s*(Visual Studio \d+ \d{4})\s+=') { $Matches[1] }
            })
            $selectedMajor = 0
            $selectedVisualStudio = $null
            foreach ($vsInstallation in $vsInstallations) {
                $major = [int]($vsInstallation.installationVersion.Split('.')[0])
                if ($major -le $selectedMajor) { continue }
                $generatorPrefix = "Visual Studio $major "
                $matchingGenerator = $availableGenerators |
                    Where-Object { $_.StartsWith($generatorPrefix, [StringComparison]::Ordinal) } |
                    Select-Object -First 1
                if ($matchingGenerator) {
                    $Generator = $matchingGenerator
                    $selectedMajor = $major
                    $selectedVisualStudio = $vsInstallation
                }
            }
            if ($selectedVisualStudio) {
                $vcInstallDirectory = Join-Path $selectedVisualStudio.installationPath 'VC'
                if (Test-Path -LiteralPath $vcInstallDirectory) {
                    $env:VCINSTALLDIR = $vcInstallDirectory + [IO.Path]::DirectorySeparatorChar
                }
            }
        }
    }
}
$results = @()
$failed = $false
foreach ($p in $selected) {
    $buildBase = Join-Path $buildRoot $p.key
    $build = Join-Path $buildBase $Configuration
    $cacheFile = Join-Path $build 'CMakeCache.txt'
    if ($Generator -and (Test-Path -LiteralPath $cacheFile)) {
        $cacheGeneratorLine = Select-String -LiteralPath $cacheFile -Pattern '^CMAKE_GENERATOR:INTERNAL=(.*)$' | Select-Object -First 1
        if ($cacheGeneratorLine) {
            $cacheGenerator = $cacheGeneratorLine.Matches[0].Groups[1].Value
            if ($cacheGenerator -ne $Generator) {
                $generatorSuffix = $Generator -replace '[^A-Za-z0-9._-]+', '-'
                $build = Join-Path $buildBase "$Configuration-$generatorSuffix"
                Write-Host "Existing cache uses '$cacheGenerator'; using a fresh build directory for '$Generator'."
            }
        }
    }
    $sourceDirectory = Join-Path $repoRoot $p.path
    $cmakeArgs = @('-S', $sourceDirectory, '-B', $build)
    $selectedCache = Join-Path $build 'CMakeCache.txt'
    if (Test-Path -LiteralPath $selectedCache) {
        $homeLine = Select-String -LiteralPath $selectedCache -Encoding UTF8 -Pattern '^CMAKE_HOME_DIRECTORY:INTERNAL=(.*)$' | Select-Object -First 1
        if ($homeLine) {
            $cachedSource = [IO.Path]::GetFullPath($homeLine.Matches[0].Groups[1].Value).TrimEnd([IO.Path]::DirectorySeparatorChar)
            $currentSource = [IO.Path]::GetFullPath($sourceDirectory).TrimEnd([IO.Path]::DirectorySeparatorChar)
            if ($cachedSource -ne $currentSource) {
                if ($cmakeVersion -lt [version]'3.24.0') { throw 'A source directory was renamed. CMake 3.24+ is required to refresh its cache, or use a new build directory.' }
                $cmakeArgs += '--fresh'
                Write-Host 'Source directory changed; refreshing CMake cache in the existing build directory.'
            }
        }
    }
    if ($Generator -notlike 'Visual Studio*' -and $Generator -ne 'Xcode') { $cmakeArgs += "-DCMAKE_BUILD_TYPE=$Configuration" }
    if ($Generator) { $cmakeArgs += @('-G', $Generator) }
    if ($Generator -like 'Visual Studio*') { $cmakeArgs += @('-A', 'x64') }
    if ($CxxCompiler) { $cmakeArgs += "-DCMAKE_CXX_COMPILER=$CxxCompiler" }
    if ($NinjaPath) { $cmakeArgs += "-DCMAKE_MAKE_PROGRAM=$NinjaPath" }
    if ($p.key -eq 'modern') {
        $cpp23 = if ($SkipCpp23) { 'OFF' } else { 'ON' }
        $modules = if ($WithModules) { 'ON' } else { 'OFF' }
        $cmakeArgs += @("-DBUILD_CPP23=$cpp23", "-DBUILD_MODULES=$modules")
    }
    if ($p.key -eq 'qt' -or $p.requiresQt) {
        $cmakeArgs += "-DQT_LEARNING_QT_PREFIX_OVERRIDE=$QtPrefix"
    }
    if ($p.key -eq 'qt') {
        $cmakeArgs += @('-DBUILD_NETWORK_LAB=ON', '-DBUILD_SQL_LAB=ON', '-DBUILD_THREADS_LAB=ON', '-DBUILD_QUICK_LAB=ON')
    }
    if ($p.key -eq 'algorithms') {
        $dsaGTest = if ($IncludeGTest) { 'ON' } else { 'OFF' }
        $dsaSanitizers = if ($EnableSanitizers) { 'ON' } else { 'OFF' }
        $cmakeArgs += @("-DBUILD_DSA_GTEST_TESTS=$dsaGTest", "-DENABLE_DSA_SANITIZERS=$dsaSanitizers")
    }
    Write-Host "=== $($p.key): $Configuration ==="
    try {
        & cmake @cmakeArgs
        if ($LASTEXITCODE -ne 0) { throw 'configure failed' }
        & cmake --build $build --config $Configuration --parallel $Jobs
        if ($LASTEXITCODE -ne 0) { throw 'build failed' }
        if ($p.tests) {
            & ctest --test-dir $build -C $Configuration --output-on-failure --timeout 60
            if ($LASTEXITCODE -ne 0) { throw 'tests failed' }
        }
        $results += [PSCustomObject]@{project=$p.key; status='PASS'; tests=[bool]$p.tests; build=$build}
    } catch {
        $failed = $true
        $results += [PSCustomObject]@{project=$p.key; status='FAIL'; error=$_.Exception.Message; build=$build}
        Write-Warning "$($p.key): $($_.Exception.Message)"
    }
}
$reportDir = Join-Path $repoRoot '.build'
New-Item -ItemType Directory -Force -Path $reportDir | Out-Null
$report = Join-Path $reportDir 'verification-report.json'
ConvertTo-Json -InputObject @($results) -Depth 4 | Set-Content -LiteralPath $report -Encoding UTF8
$results | Format-Table project,status,tests -AutoSize
Write-Host "Report: $report"
if ($failed) { throw 'One or more projects failed. See report and console output.' }
