param(
    [string]$Destination
)

$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$projectRoot = [System.IO.Directory]::GetParent($PSScriptRoot).FullName
if ([string]::IsNullOrWhiteSpace($Destination)) {
    if (Test-Path -LiteralPath (Join-Path $projectRoot 'StudyCompanion.exe')) {
        $Destination = Join-Path $projectRoot 'voice-runtime'
    } else {
        $Destination = Join-Path $projectRoot 'out/voice-runtime'
    }
}
$Destination = [System.IO.Path]::GetFullPath($Destination)
$destinationParent = [System.IO.Path]::GetDirectoryName($Destination)
$staging = $Destination + '.building'
$backup = $Destination + '.previous'
$parentRoot = [System.IO.Path]::GetPathRoot($destinationParent)
$trimCharacters = [char[]]@(92, 47)
if ($destinationParent.TrimEnd($trimCharacters) -eq $parentRoot.TrimEnd($trimCharacters)) {
    throw '语音环境不能直接写入磁盘根目录。'
}
$parentPrefix = $destinationParent.TrimEnd($trimCharacters) + [System.IO.Path]::DirectorySeparatorChar
foreach ($candidate in @($staging, $backup)) {
    $candidatePath = [System.IO.Path]::GetFullPath($candidate)
    if (-not $candidatePath.StartsWith($parentPrefix, [System.StringComparison]::OrdinalIgnoreCase)) {
        throw "构建临时目录超出目标目录：$candidatePath"
    }
}
New-Item -ItemType Directory -Path $destinationParent -Force | Out-Null

if (Test-Path -LiteralPath $staging) {
    Remove-Item -LiteralPath $staging -Recurse -Force
}
if (Test-Path -LiteralPath $backup) {
    Remove-Item -LiteralPath $backup -Recurse -Force
}
New-Item -ItemType Directory -Path $staging | Out-Null

try {
    $pythonZip = Join-Path $env:TEMP 'study-companion-python-3.11.9-embed-amd64.zip'
    $getPip = Join-Path $env:TEMP 'study-companion-get-pip.py'
    Write-Output '下载便携 Python 3.11.9…'
    Invoke-WebRequest -Uri 'https://www.python.org/ftp/python/3.11.9/python-3.11.9-embed-amd64.zip' `
        -OutFile $pythonZip -UseBasicParsing
    Expand-Archive -LiteralPath $pythonZip -DestinationPath $staging -Force

    $python = Join-Path $staging 'python.exe'
    $pathConfiguration = Join-Path $staging 'python311._pth'
    if (-not (Test-Path -LiteralPath $python) -or -not (Test-Path -LiteralPath $pathConfiguration)) {
        throw '便携 Python 文件不完整。'
    }
    $paths = Get-Content -LiteralPath $pathConfiguration -Raw
    $paths = $paths -replace '(?m)^#import site\s*$', 'import site'
    if ($paths -notmatch '(?m)^Lib\\site-packages$') {
        $paths = $paths.TrimEnd() + "`r`nLib\site-packages`r`n"
    }
    if ($paths -notmatch '(?m)^import site$') {
        $paths += "import site`r`n"
    }
    Set-Content -LiteralPath $pathConfiguration -Value $paths -Encoding ASCII

    Write-Output '配置内置依赖环境…'
    Invoke-WebRequest -Uri 'https://bootstrap.pypa.io/get-pip.py' -OutFile $getPip -UseBasicParsing
    & $python $getPip --disable-pip-version-check
    if ($LASTEXITCODE -ne 0) { throw 'pip 安装失败。' }

    Write-Output '安装本地 ASR 与语音组件…'
    & $python -m pip install --disable-pip-version-check --no-cache-dir `
        'faster-whisper==1.1.1' 'sounddevice==0.5.1' 'soundfile==0.13.1' `
        'requests==2.32.3'
    if ($LASTEXITCODE -ne 0) { throw '语音依赖安装失败。' }

    Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'voice_runtime.py') `
        -Destination (Join-Path $staging 'voice_runtime.py')
    New-Item -ItemType Directory -Path (Join-Path $staging 'models/whisper') -Force | Out-Null
    # The Whisper model is downloaded lazily on the first listen. This keeps
    # the portable-runtime build usable on a slow or offline connection.
    Write-Output 'ASR 依赖已准备，模型将在首次听写时下载。'

    $probe = "import sounddevice; import soundfile; import faster_whisper; print('voice runtime ready')"
    & $python -c $probe
    if ($LASTEXITCODE -ne 0) { throw '语音组件自检失败。' }

    if (Test-Path -LiteralPath $Destination) {
        Move-Item -LiteralPath $Destination -Destination $backup
    }
    Move-Item -LiteralPath $staging -Destination $Destination
    if (Test-Path -LiteralPath $backup) {
        Remove-Item -LiteralPath $backup -Recurse -Force
    }
    Write-Output "语音环境已构建：$Destination"
} catch {
    if (Test-Path -LiteralPath $staging) {
        Remove-Item -LiteralPath $staging -Recurse -Force
    }
    if ((Test-Path -LiteralPath $backup) -and -not (Test-Path -LiteralPath $Destination)) {
        Move-Item -LiteralPath $backup -Destination $Destination
    }
    Write-Error $_
    exit 1
}
