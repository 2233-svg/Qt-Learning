param(
    [Parameter(Mandatory=$true)][string]$BuildDir,
    [string]$ExePath = '',
    [string]$SourcePath = ''
)
$ErrorActionPreference = 'Stop'
$build = (Resolve-Path -LiteralPath $BuildDir).Path
$cache = Join-Path $build 'CMakeCache.txt'
if (-not (Test-Path -LiteralPath $cache)) { throw "CMakeCache.txt not found: $build" }
Write-Host "Shell directory: $((Get-Location).Path)"
Write-Host "Build directory: $build"
$entries = Select-String -LiteralPath $cache -Pattern '^(CMAKE_HOME_DIRECTORY|CMAKE_GENERATOR|CMAKE_BUILD_TYPE|CMAKE_CONFIGURATION_TYPES|CMAKE_CXX_COMPILER|CMAKE_GENERATOR_PLATFORM):[^=]+='
foreach ($entry in $entries) { Write-Host $entry.Line }
$metadata = Get-ChildItem -LiteralPath (Join-Path $build 'CMakeFiles') -Recurse -File -Filter 'CMakeCXXCompiler.cmake' |
    Sort-Object LastWriteTimeUtc -Descending | Select-Object -First 1
if ($metadata) {
    Select-String -LiteralPath $metadata.FullName -Pattern '^set\(CMAKE_CXX_COMPILER "|^set\(CMAKE_CXX_COMPILER_ID |^set\(CMAKE_CXX_COMPILER_VERSION ' |
        ForEach-Object { Write-Host $_.Line }
}
if ($SourcePath) {
    $source = Get-Item -LiteralPath $SourcePath
    if ($source.PSIsContainer) { throw 'SourcePath must be a source file.' }
    Write-Host "Source: $($source.FullName) modified=$($source.LastWriteTimeUtc.ToString('o'))"
}
if ($ExePath) {
    $exe = Get-Item -LiteralPath $ExePath
    if ($exe.PSIsContainer) { throw 'ExePath must be a file.' }
    Write-Host "Executable: $($exe.FullName) modified=$($exe.LastWriteTimeUtc.ToString('o'))"
    $hash = Get-FileHash -LiteralPath $exe.FullName -Algorithm SHA256
    Write-Host "Executable SHA256: $($hash.Hash)"
    if ($SourcePath -and $source.LastWriteTimeUtc -gt $exe.LastWriteTimeUtc) {
        Write-Host 'Source is newer than executable: rebuild the matching target/configuration before running.'
    }
    Write-Host 'Timestamps and hashes identify the artifact; they do not prove it was built from this source.'
}
Write-Host 'Diagnosis complete. No build, execution or cache deletion was performed.'
