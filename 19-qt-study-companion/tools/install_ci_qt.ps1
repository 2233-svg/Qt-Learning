$ErrorActionPreference = 'Stop'
$kit = 'https://download.qt.io/online/qtsdkrepository/windows_x86/desktop/qt6_6111/qt6_6111_msvc2022_64'
$package = 'qt.qt6.6111.win64_msvc2022_64'
$file = '6.11.1-0-202605090529qtbase-Windows-Windows_11_24H2-MSVC2022-Windows-Windows_11_24H2-X86_64.7z'
$hash = '7f97edc3937fec7383eb865e010ed5128155bf9c80a563abca450860f3e9bef5'
$archive = Join-Path $env:RUNNER_TEMP 'qtbase-6.11.1-msvc2022.7z'
$destination = Join-Path $env:RUNNER_TEMP 'qt-6.11.1-msvc2022'
[void][System.IO.Directory]::CreateDirectory($destination)

curl.exe --fail --silent --show-error --location --retry 3 --output $archive "$kit/$package/$file"
if ($LASTEXITCODE -ne 0 -or (Get-FileHash -LiteralPath $archive).Hash -ne $hash) {
    throw 'Qt Base download or checksum failed'
}
Push-Location -LiteralPath $destination
try {
    cmake -E tar xf $archive
    if ($LASTEXITCODE -ne 0) {
        throw 'Qt Base archive extraction failed'
    }
} finally {
    Pop-Location
}

$bin = Join-Path $destination 'bin'
Set-Content -LiteralPath (Join-Path $bin 'qt.conf') -Value "[Paths]`nPrefix=.." -Encoding ascii
Add-Content -LiteralPath $env:GITHUB_ENV -Value "QT_ROOT_DIR=$destination" -Encoding utf8
Add-Content -LiteralPath $env:GITHUB_PATH -Value $bin -Encoding utf8
