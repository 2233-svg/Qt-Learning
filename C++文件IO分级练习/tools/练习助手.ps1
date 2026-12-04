# 仅配置、构建与运行，不包含题目实现，也不修改 exercises。
[CmdletBinding()]
param(
    [ValidateSet(
        'io01_write_text',
        'io02_read_lines',
        'io03_append_modes',
        'io04_formatted_input',
        'io05_stream_states',
        'io06_raii_exceptions',
        'io07_binary_copy',
        'io08_seek_records',
        'io09_paths_directories',
        'io10_traverse_filter',
        'io11_utf8_newlines',
        'io12_csv_parser',
        'io13_config_parser',
        'io14_binary_protocol',
        'io15_external_sort',
        'io16_log_rotation',
        'io17_safe_replace',
        'io18_concurrent_pipeline',
        'io19_windows_mapping',
        'io20_durability',
        'io21_hostile_input',
        'io22_io_benchmark',
        'io23_capstone_sync',
        'io24_capstone_store'
    )]
    [string]$Target = 'io01_write_text',
    [ValidateSet('Debug', 'Release')]
    [string]$Configuration = 'Debug',
    [switch]$Run
)

$ErrorActionPreference = 'Stop'
$practiceRoot = Split-Path -Parent $PSScriptRoot
$practiceBuild = Join-Path $practiceRoot 'build'

if (-not (Get-Command cmake -ErrorAction SilentlyContinue)) {
    throw '找不到 cmake，请安装 Visual Studio 的 C++ CMake 工具。'
}

& cmake -S $practiceRoot -B $practiceBuild
if ($LASTEXITCODE -ne 0) { throw 'CMake 配置失败。' }

& cmake --build $practiceBuild --config $Configuration --target $Target
if ($LASTEXITCODE -ne 0) {
    throw '构建失败。若该题仍只有中文注释，请先实现自己的 main 和练习代码。'
}

if ($Run) {
    $practiceExecutable = Join-Path $practiceBuild "bin/$Configuration/$Target.exe"
    if (-not (Test-Path -LiteralPath $practiceExecutable -PathType Leaf)) {
        throw "找不到可执行文件：$practiceExecutable"
    }
    & $practiceExecutable
    $practiceExitCode = $LASTEXITCODE
    Write-Host "程序退出码：$practiceExitCode"
    exit $practiceExitCode
}
