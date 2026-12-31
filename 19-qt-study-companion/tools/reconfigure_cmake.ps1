param(
    [string]$Generator,
    [string]$BuildDirectory = "out/build/msvc-x64",
    [string]$QtRoot,
    [string[]]$CMakeOptions = @(),
    [switch]$Build,
    [switch]$Install,
    [switch]$Run,
    [ValidateSet("Debug", "Release", "RelWithDebInfo", "MinSizeRel")]
    [string]$Configuration = "Release"
)

$ErrorActionPreference = "Stop"

$sourceDirectory = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$buildPath = [System.IO.Path]::GetFullPath((Join-Path $sourceDirectory $BuildDirectory))
$sourcePrefix = $sourceDirectory.TrimEnd('\', '/') + [System.IO.Path]::DirectorySeparatorChar
if (-not $buildPath.StartsWith($sourcePrefix, [System.StringComparison]::OrdinalIgnoreCase)) {
    throw "Build directory must be inside the project directory: $buildPath"
}

$cmakePath = (Get-Command cmake.exe -CommandType Application -ErrorAction SilentlyContinue).Source
$visualStudioMajors = @()
$vswherePath = Join-Path ${env:ProgramFiles(x86)} "Microsoft Visual Studio\Installer\vswhere.exe"

if (Test-Path $vswherePath) {
    $vswhereArguments = @("-sort", "-products", "*", "-requires", "Microsoft.VisualStudio.Component.VC.Tools.x86.x64")
    $visualStudioMajors = @(& $vswherePath @vswhereArguments -property installationVersion |
        ForEach-Object { ([version]$_).Major } | Sort-Object -Descending -Unique)
    $visualStudioCmake = & $vswherePath @vswhereArguments `
        -find "Common7\IDE\CommonExtensions\Microsoft\CMake\CMake\bin\cmake.exe" |
        Select-Object -First 1
    if ($visualStudioCmake) {
        $cmakePath = $visualStudioCmake
    }
}

if (-not $cmakePath) {
    throw "CMake was not found in Visual Studio or on PATH. Install the Visual Studio CMake component."
}

if (-not $Generator) {
    if (-not $visualStudioMajors) {
        throw "Visual Studio was not found through vswhere. Pass -Generator, for example -Generator 'Visual Studio 17 2022'."
    }
    $availableGenerators = @(& $cmakePath --help | ForEach-Object {
        if ($_ -match '^\s*\*?\s*(Visual Studio\s+\d+\s+\d{4})\s+(?:=|-)') {
            $Matches[1]
        }
    })
    foreach ($visualStudioMajor in $visualStudioMajors) {
        $Generator = $availableGenerators |
            Where-Object { $_ -match "^Visual Studio $visualStudioMajor " } |
            Select-Object -First 1
        if ($Generator) { break }
    }

    if (-not $Generator) {
        throw "CMake does not list a generator for the installed Visual Studio versions. Pass -Generator explicitly or update CMake."
    }
}

$qtComponents = @("Qt6", "Qt6Quick", "Qt6Quick3D", "Qt6QuickControls2", "Qt6Network",
    "Qt6Sql", "Qt6Widgets", "Qt6WebEngineQuick")
$qtCandidates = @(($env:QT_ROOT_DIR -split ';') + ($env:CMAKE_PREFIX_PATH -split ';'))
$kitFile = Join-Path $sourceDirectory "qt-kit.txt"
if (Test-Path -LiteralPath $kitFile -PathType Leaf) {
    $qtCandidates += Get-Content -LiteralPath $kitFile -TotalCount 1
}
foreach ($drive in Get-PSDrive -PSProvider FileSystem) {
    $qtDirectory = Join-Path $drive.Root "Qt"
    $qtCandidates += Get-ChildItem -LiteralPath $qtDirectory -Directory -ErrorAction SilentlyContinue |
        Where-Object { $_.Name -match '^6\.\d+\.\d+$' -and [version]$_.Name -ge [version]'6.5.0' } |
        Sort-Object { [version]$_.Name } -Descending |
        ForEach-Object { Join-Path $_.FullName "msvc2022_64"; Join-Path $_.FullName "msvc2019_64" }
}
$qtCandidates = if ($QtRoot) { @($QtRoot) } else { $qtCandidates }
$qtKit = $qtCandidates | Where-Object {
    $candidate = $_
    $candidate -and -not ($qtComponents | Where-Object {
        -not (Test-Path -LiteralPath (Join-Path $candidate "lib/cmake/$_/${_}Config.cmake") -PathType Leaf)
    })
} | Select-Object -First 1
if (-not $qtKit) {
    throw "Qt 6.5+ MSVC x64 with Qt Quick 3D and Qt WebEngine was not found. Install a complete kit or pass -QtRoot."
}

$voiceArchive = Join-Path $sourceDirectory "assets/voice-library.zip"
if (Test-Path -LiteralPath $voiceArchive -PathType Leaf) {
    $voiceFile = [System.IO.File]::OpenRead($voiceArchive)
    try {
        $archiveHeader = New-Object byte[] 4
        $headerLength = $voiceFile.Read($archiveHeader, 0, $archiveHeader.Length)
    } finally {
        $voiceFile.Dispose()
    }
    if ($headerLength -ne 4 -or [BitConverter]::ToString($archiveHeader) -ne "50-4B-03-04") {
        & git -C $sourceDirectory lfs pull --include="19-qt-study-companion/assets/voice-library.zip" --exclude=""
        if ($LASTEXITCODE -ne 0) {
            throw "Could not restore the tracked voice archive. Install Git LFS and check access to the repository."
        }
    }
} else {
    throw "The tracked assets/voice-library.zip is missing. Check that the repository was fully cloned."
}

$installPath = Join-Path $sourceDirectory "out/install"
Write-Host "Project:    $sourceDirectory"
Write-Host "Build dir:  $buildPath"
Write-Host "Generator:  $Generator"
Write-Host "Qt kit:     $qtKit"

& $cmakePath --fresh -S $sourceDirectory -B $buildPath -G $Generator -A x64 "-DCMAKE_PREFIX_PATH=$qtKit" @CMakeOptions
if ($LASTEXITCODE -ne 0) {
    throw "CMake configuration failed with exit code $LASTEXITCODE."
}

if ($Build -or $Install -or $Run) {
    & $cmakePath --build $buildPath --config $Configuration --parallel
    if ($LASTEXITCODE -ne 0) {
        throw "Build failed with exit code $LASTEXITCODE."
    }
}

if ($Install -or $Run) {
    & $cmakePath --install $buildPath --config $Configuration --prefix $installPath
    if ($LASTEXITCODE -ne 0) {
        throw "Installation failed with exit code $LASTEXITCODE."
    }
    $executable = Join-Path $installPath "bin/StudyCompanion.exe"
    Write-Host "Installed:  $executable"
    if ($Run) {
        Start-Process -FilePath $executable
    }
}
