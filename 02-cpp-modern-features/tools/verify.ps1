param([ValidateSet('Debug','Release')][string]$Configuration = 'Release', [switch]$InitialState, [switch]$DirectSolution)
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$buildPath = Join-Path $root 'build-practice'
& cmake --build $buildPath --config $Configuration --parallel 2
if ($LASTEXITCODE -ne 0) { throw 'Build failed.' }
& ctest --test-dir $buildPath -C $Configuration --output-on-failure
if ($LASTEXITCODE -ne 0) { throw 'Reference checks failed.' }
if ($InitialState) {
    foreach ($name in @('cpp11_01_auto_decltype','cpp14_01_generic_lambda','cpp17_01_structured_bindings','cpp20_01_concepts','cpp23_01_expected')) {
        $exe = Join-Path $buildPath "$Configuration\$name.exe"
        if (-not (Test-Path -LiteralPath $exe)) { continue }
        & $exe --exercise
        if ($LASTEXITCODE -ne 2 -and $LASTEXITCODE -ne 77) { throw "Initial TODO state incorrect: $name" }
    }
    $moduleExercise = Join-Path $buildPath "$Configuration\cpp20_04_modules_exercise.exe"
    if (Test-Path -LiteralPath $moduleExercise) {
        & $moduleExercise
        if ($LASTEXITCODE -ne 1) { throw 'Unfinished module exercise should fail.' }
    }
}
if ($DirectSolution) {
    $vswhere = Join-Path ${env:ProgramFiles(x86)} 'Microsoft Visual Studio\Installer\vswhere.exe'
    $vsRoot = & $vswhere -version '[17.0,18.0)' -requires Microsoft.Component.MSBuild -property installationPath
    if (-not $vsRoot) { throw 'VS2022 is required for the root v143 solution.' }
    $msbuild = Join-Path ($vsRoot | Select-Object -First 1) 'MSBuild\Current\Bin\MSBuild.exe'
    & $msbuild (Join-Path $root '02-cpp-modern-features.sln') /m:2 "/p:Configuration=$Configuration" /p:Platform=x64 /verbosity:minimal
    if ($LASTEXITCODE -ne 0) { throw 'Root VS solution build failed.' }
    foreach ($exe in Get-ChildItem -LiteralPath (Join-Path $root "build-direct-vs\$Configuration") -Filter '*.exe') {
        $output = & $exe.FullName --check
        if ($LASTEXITCODE -ne 0 -and $LASTEXITCODE -ne 77) { $output | Write-Host; throw "Direct VS check failed: $($exe.Name)" }
    }
    Write-Host 'All direct VS reference checks passed.'
}
