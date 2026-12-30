param(
    [string]$Generator,
    [string]$BuildDirectory = "out/build/msvc-x64",
    [switch]$Build,
    [ValidateSet("Debug", "Release", "RelWithDebInfo", "MinSizeRel")]
    [string]$Configuration = "Debug"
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

Write-Host "Project:    $sourceDirectory"
Write-Host "Build dir:  $buildPath"
Write-Host "Generator:  $Generator"

& $cmakePath --fresh -S $sourceDirectory -B $buildPath -G $Generator -A x64
if ($LASTEXITCODE -ne 0) {
    throw "CMake configuration failed with exit code $LASTEXITCODE."
}

if ($Build) {
    & $cmakePath --build $buildPath --config $Configuration
    if ($LASTEXITCODE -ne 0) {
        throw "Build failed with exit code $LASTEXITCODE."
    }
}
