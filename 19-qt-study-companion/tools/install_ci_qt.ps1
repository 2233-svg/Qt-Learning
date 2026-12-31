param([switch]$Full)

$ErrorActionPreference = 'Stop'
$version = '6.11.1'
$repository = 'https://download.qt.io/online/qtsdkrepository/windows_x86'
$kit = "$repository/desktop/qt6_6111/qt6_6111_msvc2022_64"
$archiveVariant = 'Windows-Windows_11_24H2-MSVC2022-Windows-Windows_11_24H2-X86_64'
$destination = Join-Path $env:RUNNER_TEMP "qt-$version-msvc2022"
$downloads = Join-Path $env:RUNNER_TEMP "qt-$version-downloads"
[void][System.IO.Directory]::CreateDirectory($destination)
[void][System.IO.Directory]::CreateDirectory($downloads)

$baseModules = [ordered]@{
    qtbase        = '7f97edc3937fec7383eb865e010ed5128155bf9c80a563abca450860f3e9bef5'
    qtsvg         = '1d75ccf1f1a8fc78612c2c78bc2448f8f68949096d38ff9afe21980e0cb3d9b5'
    qtdeclarative = 'fc716b905581922ee8254740ae0017fcdc90b58138109ce0d9a927c099412f44'
    qttools       = '748f455851e0d81cd0e65232f6110840eda2bb980c4a4abf7e58ce97c2ff0f71'
}
$addOns = [ordered]@{
    qtquick3d     = '6ff053df3589cd7c444f2f85881138fc2e4254810293e587bd428723594a068c'
    qtshadertools = 'e95dfb3d961bb27c7315b684f74213245b63965add30936ce6f51e5b1be4e124'
    qtpositioning = '25fc3cf85eba7eb214f9399150e21da99fb8b9aa2032030ec7f921f84161ae2b'
    qtwebchannel  = '9921b671c6b7c4e66dd34d1d0b6aafdd5ce1abf10d1b264fe19c52bce028f54e'
    qtserialport  = '8c9f3d91917ea5ecf8e6175fa02dd20578e82ea19e11f157fe9ca66e335fee51'
}
$packages = @(
    foreach ($module in $baseModules.Keys) {
        if ($Full -or $module -eq 'qtbase') {
            @{
                Name = $module
                Url = "$kit/qt.qt6.6111.win64_msvc2022_64/6.11.1-0-202605090529$module-$archiveVariant.7z"
                Sha256 = $baseModules[$module]
            }
        }
    }
    if ($Full) {
        foreach ($module in $addOns.Keys) {
            @{
                Name = $module
                Url = "$kit/qt.qt6.6111.addons.$module.win64_msvc2022_64/6.11.1-0-202605090529$module-$archiveVariant.7z"
                Sha256 = $addOns[$module]
            }
        }
        @{
            Name = 'qtwebengine'
            Url = "$repository/extensions/qtwebengine/6111/msvc2022_64/extensions.qtwebengine.6111.win64_msvc2022_64/6.11.1-0-202605090527qtwebengine-$archiveVariant.7z"
            Sha256 = 'c9447ef7ac148a6bfe1e3b31a79492c63741a819e087f3ad27c9af27cd2951c8'
        }
    }
)

$packages | ForEach-Object -Parallel {
    $ErrorActionPreference = 'Stop'
    $archive = Join-Path $using:downloads "$($_.Name).7z"
    if ((Test-Path -LiteralPath $archive) -and (Get-FileHash -LiteralPath $archive).Hash -eq $_.Sha256) {
        return
    }
    Write-Host "Downloading $($_.Name)"
    curl.exe --fail --silent --show-error --location --retry 3 --output $archive $_.Url
    if ($LASTEXITCODE -ne 0 -or (Get-FileHash -LiteralPath $archive).Hash -ne $_.Sha256) {
        throw "Qt archive download or checksum failed for $($_.Name)"
    }
} -ThrottleLimit 4

Push-Location -LiteralPath $destination
try {
    foreach ($package in $packages) {
        $archive = Join-Path $downloads "$($package.Name).7z"
        Write-Host "Extracting $($package.Name)"
        cmake -E tar xf $archive
        if ($LASTEXITCODE -ne 0) {
            throw "Qt archive extraction failed for $($package.Name)"
        }
    }
} finally {
    Pop-Location
}

$bin = Join-Path $destination 'bin'
Set-Content -LiteralPath (Join-Path $bin 'qt.conf') -Value "[Paths]`nPrefix=.." -Encoding ascii
Add-Content -LiteralPath $env:GITHUB_ENV -Value "QT_ROOT_DIR=$destination" -Encoding utf8
Add-Content -LiteralPath $env:GITHUB_PATH -Value $bin -Encoding utf8
