param(
    [string]$ApplicationDirectory,
    [Parameter(Mandatory = $true)]
    [string]$CharacterId,
    [string]$VoiceIndex,
    [string]$TrainerDirectory,
    [ValidateSet('Training', 'Service', 'StopService', 'PrepareData', 'FormatDataset',
        'TrainSoVITS', 'TrainGPT', 'TrainAll', 'ApplyWeights', 'RestoreZeroShot')]
    [string]$Mode = 'Training',
    [ValidateRange(1, 8)]
    [int]$SovitsBatch = 1,
    [ValidateRange(1, 50)]
    [int]$SovitsEpochs = 2,
    [ValidateSet(16, 32, 64, 128)]
    [int]$LoraRank = 16,
    [ValidateRange(1, 50)]
    [int]$SaveEvery = 1,
    [ValidateRange(1, 8)]
    [int]$GptBatch = 1,
    [ValidateRange(1, 50)]
    [int]$GptEpochs = 6,
    [ValidateRange(1, 50)]
    [int]$GptSaveEvery = 1,
    [switch]$GradientCheckpoint,
    [switch]$LowVram,
    [string]$GptWeight,
    [string]$SovitsWeight,
    [ValidateRange(1, 65535)]
    [int]$Port = 9880,
    [ValidateRange(10, 900)]
    [int]$StartupTimeoutSeconds = 180
)

$ErrorActionPreference = 'Stop'
[Console]::InputEncoding = [System.Text.UTF8Encoding]::new($false)
[Console]::OutputEncoding = [System.Text.UTF8Encoding]::new($false)
$OutputEncoding = [System.Text.UTF8Encoding]::new($false)

function Write-TrainerStage([int]$Progress, [string]$Message) {
    $event = @{ kind = 'stage'; progress = $Progress; message = $Message } | ConvertTo-Json -Compress
    Write-Output "STUDY_VOICE $event"
}

function Test-LocalTcpPort([int]$Port) {
    $client = [System.Net.Sockets.TcpClient]::new()
    try {
        $pending = $client.BeginConnect('127.0.0.1', $Port, $null, $null)
        if (-not $pending.AsyncWaitHandle.WaitOne(350)) {
            return $false
        }
        $client.EndConnect($pending)
        return $true
    } catch {
        return $false
    } finally {
        $client.Dispose()
    }
}

function Test-GptSoVitsApi([int]$Port) {
    try {
        $response = Invoke-WebRequest -UseBasicParsing -TimeoutSec 2 `
            -Uri "http://127.0.0.1:$Port/openapi.json"
        return $response.StatusCode -eq 200 -and $response.Content -match '"/tts"'
    } catch {
        return $false
    }
}

if ($Mode -eq 'StopService') {
    Write-TrainerStage 20 '正在检查本机零样本语音服务…'
} elseif ($Mode -in @('TrainSoVITS', 'TrainGPT', 'TrainAll')) {
    Write-TrainerStage 5 '正在准备本机 GPT-SoVITS v3 训练环境…'
} elseif ($Mode -eq 'ApplyWeights' -or $Mode -eq 'RestoreZeroShot') {
    Write-TrainerStage 5 '正在准备切换角色语音权重…'
} else {
    Write-TrainerStage 5 '正在检查 GPT-SoVITS 组件、角色音频和磁盘空间…'
}

if ([string]::IsNullOrWhiteSpace($ApplicationDirectory)) {
    $scriptParent = [System.IO.Directory]::GetParent($PSScriptRoot).FullName
    if (Test-Path -LiteralPath (Join-Path $scriptParent 'StudyCompanion.exe')) {
        $ApplicationDirectory = $scriptParent
    } elseif (Test-Path -LiteralPath (Join-Path $scriptParent 'out/install/bin/StudyCompanion.exe')) {
        $ApplicationDirectory = Join-Path $scriptParent 'out/install/bin'
    } else {
        throw '找不到 StudyCompanion.exe 所在目录。'
    }
}

$ApplicationDirectory = [System.IO.Path]::GetFullPath($ApplicationDirectory)
if ($CharacterId -notmatch '^[a-z0-9-]+$') {
    throw "角色 ID 格式不正确：$CharacterId"
}

if ($Mode -eq 'Training') {
    if ([string]::IsNullOrWhiteSpace($VoiceIndex)) {
        $VoiceIndex = Join-Path $ApplicationDirectory "voice-library/$CharacterId/index.json"
    }
    $voiceDecoder = Join-Path $ApplicationDirectory 'voice-tools/vgmstream/vgmstream-cli.exe'
    $voicePython = Join-Path $ApplicationDirectory 'voice-runtime/python.exe'
    if (-not (Test-Path -LiteralPath $voicePython -PathType Leaf)) {
        $voicePython = Join-Path $ApplicationDirectory 'document-ai-runtime/python.exe'
    }
    $prepareScript = Join-Path $ApplicationDirectory 'voice-tools/prepare_voice_training.py'
    foreach ($path in @($VoiceIndex, $voiceDecoder, $voicePython, $prepareScript)) {
        if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
            throw "项目语音素材或工具缺失：$path"
        }
    }
}

if ([string]::IsNullOrWhiteSpace($TrainerDirectory)) {
    $scriptParent = [System.IO.Directory]::GetParent($PSScriptRoot).FullName
    if ((Test-Path -LiteralPath (Join-Path $scriptParent 'CMakeLists.txt') -PathType Leaf) -and
        (Test-Path -LiteralPath (Join-Path $scriptParent 'src/studycompanion.cpp') -PathType Leaf)) {
        $TrainerDirectory = Join-Path $scriptParent 'data/gpt-sovits'
    } else {
        $TrainerDirectory = Join-Path $env:LOCALAPPDATA 'QtLearning/StudyCompanion/gpt-sovits'
    }
}
$TrainerDirectory = [System.IO.Path]::GetFullPath($TrainerDirectory)

function Stop-StudyVoiceService {
    param(
        [int]$CheckProgress = 40,
        [int]$StopProgress = 60,
        [int]$DoneProgress = 100,
        [switch]$QuietWhenMissing
    )
    $listeners = @(Get-NetTCPConnection -LocalPort $Port -State Listen -ErrorAction SilentlyContinue)
    $listeningPids = @($listeners |
        Select-Object -ExpandProperty OwningProcess -Unique |
        Where-Object { $_ -gt 0 })
    if ($listeningPids.Count -eq 0) {
        if (-not $QuietWhenMissing) {
            Write-TrainerStage $DoneProgress '零样本语音服务当前没有运行。'
        }
        return
    }

    Write-TrainerStage $CheckProgress "正在核对监听 $Port 端口的服务进程…"
    $runtimeCandidates = @(
        (Join-Path $TrainerDirectory 'runtime/python.exe'),
        (Join-Path $TrainerDirectory 'python.exe'),
        (Join-Path $TrainerDirectory 'venv/Scripts/python.exe')
    ) | ForEach-Object { [System.IO.Path]::GetFullPath($_) }
    $ownedPids = @()
    $foreignPids = @()
    foreach ($servicePid in $listeningPids) {
        $service = Get-CimInstance Win32_Process -Filter "ProcessId = $servicePid" -ErrorAction SilentlyContinue
        $owned = $false
        if ($null -ne $service -and -not [string]::IsNullOrWhiteSpace($service.ExecutablePath)) {
            $serviceExecutable = [System.IO.Path]::GetFullPath($service.ExecutablePath)
            $isRuntime = $false
            foreach ($candidate in $runtimeCandidates) {
                if ([string]::Equals($serviceExecutable, $candidate,
                        [System.StringComparison]::OrdinalIgnoreCase)) {
                    $isRuntime = $true
                    break
                }
            }
            $isApi = $null -ne $service.CommandLine -and
                $service.CommandLine.IndexOf('api_v2.py', [System.StringComparison]::OrdinalIgnoreCase) -ge 0
            $owned = $isRuntime -and $isApi
        }
        if ($owned) {
            $ownedPids += $servicePid
        } else {
            $foreignPids += $servicePid
        }
    }
    if ($foreignPids.Count -gt 0) {
        throw "端口 $Port 被其他程序占用（进程 $($foreignPids -join '、')），它不是桌宠启动的 GPT-SoVITS 服务，未执行终止。"
    }
    if ($ownedPids.Count -eq 0) {
        if (-not $QuietWhenMissing) {
            Write-TrainerStage $DoneProgress '零样本语音服务当前没有运行。'
        }
        return
    }

    Write-TrainerStage $StopProgress '正在停止零样本语音服务并释放显存…'
    foreach ($ownedPid in $ownedPids) {
        Stop-Process -Id $ownedPid -Force -ErrorAction Stop
    }
    $deadline = (Get-Date).AddSeconds(15)
    while ((Get-Date) -lt $deadline) {
        $alive = @($ownedPids | Where-Object { Get-Process -Id $_ -ErrorAction SilentlyContinue })
        $stillListening = @(Get-NetTCPConnection -LocalPort $Port -State Listen -ErrorAction SilentlyContinue |
            Where-Object { $ownedPids -contains $_.OwningProcess })
        if ($alive.Count -eq 0 -and $stillListening.Count -eq 0) {
            break
        }
        Start-Sleep -Milliseconds 250
    }
    $remaining = @($ownedPids | Where-Object { Get-Process -Id $_ -ErrorAction SilentlyContinue })
    if ($remaining.Count -gt 0) {
        throw "零样本语音服务进程没有退出：$($remaining -join '、')。"
    }
    Write-TrainerStage $DoneProgress '零样本语音服务已停止，显存已释放。'
}

if ($Mode -eq 'StopService') {
    Stop-StudyVoiceService
    exit 0
}

$trainerParent = Split-Path -Parent $TrainerDirectory
$legacyTrainer = Join-Path $ApplicationDirectory 'gpt-sovits'
if (-not (Test-Path -LiteralPath $TrainerDirectory) -and
    (Test-Path -LiteralPath (Join-Path $legacyTrainer 'go-webui.bat') -PathType Leaf)) {
    New-Item -ItemType Directory -Path $trainerParent -Force | Out-Null
    Write-Output '正在将现有 GPT-SoVITS 和训练结果迁移到应用数据目录…'
    if ([System.IO.Path]::GetPathRoot($legacyTrainer) -eq [System.IO.Path]::GetPathRoot($TrainerDirectory)) {
        [System.IO.Directory]::Move($legacyTrainer, $TrainerDirectory)
    } else {
        $migrationDirectory = "$TrainerDirectory.migrating"
        & robocopy.exe $legacyTrainer $migrationDirectory /E /XJ /R:2 /W:1 /NFL /NDL /NP | Out-Null
        if ($LASTEXITCODE -ge 8) {
            throw "GPT-SoVITS 迁移失败，Robocopy 退出码 $LASTEXITCODE。"
        }
        [System.IO.Directory]::Move($migrationDirectory, $TrainerDirectory)
    }
}
$webuiScript = Join-Path $TrainerDirectory 'go-webui.bat'
$nvidiaSmi = Get-Command 'nvidia-smi.exe' -ErrorAction SilentlyContinue
$memory = if ($null -ne $nvidiaSmi) {
    & $nvidiaSmi.Source --query-gpu=memory.total --format=csv,noheader,nounits 2>$null |
        ForEach-Object { if ($_.Trim() -match '^\d+$') { [int]$_.Trim() } }
}
$maxMemory = ($memory | Measure-Object -Maximum).Maximum
$hardware = if (!$maxMemory) {
    '未检测到可用的 NVIDIA 显存。请先验证零样本推理；LoRA 微调需在符合要求的设备上进行。'
} elseif ($maxMemory -lt 8000) {
    "检测到最高 $maxMemory MiB 显存。建议先使用零样本克隆，无需在本机做 LoRA 微调；v3 LoRA 官方建议至少 8 GB 显存。"
} else {
    "检测到最高 $maxMemory MiB 显存。可先用零样本克隆，再按需要选择 LoRA 微调。"
}
$hardwareEvent = @{ kind = 'hardware'; message = $hardware } | ConvertTo-Json -Compress
Write-Output "STUDY_VOICE $hardwareEvent"

if (-not (Test-Path -LiteralPath $webuiScript -PathType Leaf)) {
    $archiveUrl = 'https://hf-mirror.com/lj1995/GPT-SoVITS-windows-package/resolve/main/GPT-SoVITS-v3lora-20250228.7z?download=true'
    $archiveName = 'GPT-SoVITS-v3lora-20250228.7z'
    $bundledArchivePath = Join-Path $ApplicationDirectory "voice-tools/$archiveName"
    $bundledArchiveAvailable = (Test-Path -LiteralPath $bundledArchivePath -PathType Leaf) `
        -and (Get-Item -LiteralPath $bundledArchivePath).Length -ge 6GB
    $trainerDrive = [System.IO.Path]::GetPathRoot($trainerDirectory).Substring(0, 1)
    $downloadDirectoryName = 'StudyCompanion-GPT-SoVITS'
    $downloadDrive = $null
    if ($bundledArchiveAvailable) {
        $archivePath = $bundledArchivePath
        $downloadDirectory = Split-Path -Parent $bundledArchivePath
        $removeArchiveAfterInstall = $false
        Write-Output '正在使用项目内置的 GPT-SoVITS 训练包…'
    } else {
        $localDrives = Get-PSDrive -PSProvider FileSystem |
            Where-Object { $_.Name -ne $trainerDrive -and $_.Root -match '^[A-Za-z]:\\$' }
        $downloadDrive = $localDrives | Where-Object {
            $candidateArchive = Join-Path (Join-Path $_.Root $downloadDirectoryName) $archiveName
            (Test-Path -LiteralPath $candidateArchive -PathType Leaf) `
                -and (Get-Item -LiteralPath $candidateArchive).Length -ge 6GB
        } | Sort-Object Free -Descending | Select-Object -First 1
        if ($null -eq $downloadDrive) {
            $downloadDrive = $localDrives | Where-Object { $_.Name -ne 'C' -and $_.Free -ge 6.5GB } |
                Sort-Object Free -Descending | Select-Object -First 1
        }
        if ($null -eq $downloadDrive) {
            $downloadDrive = $localDrives | Where-Object { $_.Free -ge 6.5GB } |
                Sort-Object Free -Descending | Select-Object -First 1
        }
        if ($null -eq $downloadDrive) {
            $downloadDrive = $localDrives | Where-Object { $_.Name -eq $trainerDrive -and $_.Free -ge 18.5GB } |
                Select-Object -First 1
        }
        if ($null -eq $downloadDrive) {
            throw '磁盘可用空间不足。另一块磁盘需留 6.5 GB，或项目所在磁盘需留 18.5 GB。'
        }
        $downloadDirectory = Join-Path $downloadDrive.Root $downloadDirectoryName
        $archivePath = Join-Path $downloadDirectory $archiveName
        $removeArchiveAfterInstall = $true
    }
    $stagingDirectory = "$TrainerDirectory.installing"
    $stagingMarker = "$stagingDirectory.studycompanion-managed-install"
    if ((Get-PSDrive -Name $trainerDrive).Free -lt 12GB) {
        throw '桌宠项目所在磁盘可用空间不足 12 GB，无法解压 GPT-SoVITS 整合包。'
    }
    if (Test-Path -LiteralPath $trainerDirectory) {
        throw "GPT-SoVITS 目录已存在但不完整：$trainerDirectory"
    }
    $resumeStaging = Test-Path -LiteralPath $stagingDirectory -PathType Container
    if ($resumeStaging) {
        if (-not (Test-Path -LiteralPath $stagingMarker -PathType Leaf)) {
            throw "检测到未完成的解压目录，请先检查：$stagingDirectory"
        }
    }

    New-Item -ItemType Directory -Path $downloadDirectory -Force | Out-Null
    $archiveNeedsDownload = -not (Test-Path -LiteralPath $archivePath -PathType Leaf)
    if (-not $archiveNeedsDownload) {
        $archiveNeedsDownload = (Get-Item -LiteralPath $archivePath).Length -lt 6GB
    }
    if ($archiveNeedsDownload) {
        if ($null -eq $downloadDrive -or (Get-PSDrive -Name $downloadDrive.Name).Free -lt 7GB) {
            throw '系统临时目录可用空间不足 7 GB，无法下载 GPT-SoVITS 整合包。'
        }
        Write-TrainerStage 20 '正在下载 GPT-SoVITS 官方 Windows 训练整合包（约 6.8 GB）…'
        $curl = Get-Command 'curl.exe' -ErrorAction SilentlyContinue
        if ($null -eq $curl) {
            throw '找不到 curl.exe，无法下载 GPT-SoVITS 整合包。'
        }
        & $curl.Source -L --retry 4 --retry-delay 2 --fail --silent --show-error `
            --output $archivePath $archiveUrl
        if ($LASTEXITCODE -ne 0) {
            throw "GPT-SoVITS 整合包下载失败，curl 退出码 $LASTEXITCODE。"
        }
    }

    $extractor = if ($bundledArchiveAvailable) {
        Join-Path $ApplicationDirectory 'voice-tools/7zr.exe'
    } else {
        Join-Path $downloadDirectory '7zr.exe'
    }
    if (-not (Test-Path -LiteralPath $extractor -PathType Leaf)) {
        Write-Output '正在准备 7z 解压组件…'
        $curl = Get-Command 'curl.exe' -ErrorAction SilentlyContinue
        if ($null -eq $curl) {
            throw '找不到 curl.exe，无法下载 7z 解压组件。'
        }
        & $curl.Source -L --retry 3 --retry-delay 1 --fail --silent --show-error `
            --output $extractor 'https://www.7-zip.org/a/7zr.exe'
        if ($LASTEXITCODE -ne 0) {
            throw "7z 解压组件下载失败，curl 退出码 $LASTEXITCODE。"
        }
    }
    Write-TrainerStage 42 '正在校验训练整合包…'
    & $extractor l $archivePath *> $null
    if ($LASTEXITCODE -ne 0) {
        if ($bundledArchiveAvailable) {
            throw '项目内置的 GPT-SoVITS 训练包校验失败。'
        }
        Write-TrainerStage 42 '训练整合包不完整，正在重新下载一次…'
        Remove-Item -LiteralPath $archivePath -Force
        $curl = Get-Command 'curl.exe' -ErrorAction Stop
        & $curl.Source -L --retry 4 --retry-delay 2 --fail --silent --show-error `
            --output $archivePath $archiveUrl
        if ($LASTEXITCODE -ne 0) {
            throw "GPT-SoVITS 整合包重试下载失败，curl 退出码 $LASTEXITCODE。"
        }
        & $extractor l $archivePath *> $null
        if ($LASTEXITCODE -ne 0) {
            throw '训练整合包二次校验失败，压缩文件不完整。'
        }
    }

    Write-TrainerStage 56 '正在解压 GPT-SoVITS 到桌宠项目目录…'
    if (-not $resumeStaging) {
        New-Item -ItemType Directory -Path $trainerParent -Force | Out-Null
        New-Item -ItemType Directory -Path $stagingDirectory | Out-Null
        New-Item -ItemType File -Path $stagingMarker | Out-Null
    }
    & $extractor x -y -aoa "-o$stagingDirectory" $archivePath *> $null
    if ($LASTEXITCODE -ne 0) {
        throw "GPT-SoVITS 整合包解压失败，7z 退出码 $LASTEXITCODE。"
    }
    $webui = Get-ChildItem -LiteralPath $stagingDirectory -Filter 'go-webui.bat' `
        -Recurse -File | Select-Object -First 1
    if ($null -eq $webui) {
        throw '解压结果缺少 GPT-SoVITS WebUI 启动器。'
    }
    $packageRoot = $webui.Directory.FullName
    Move-Item -LiteralPath $packageRoot -Destination $trainerDirectory
    Remove-Item -LiteralPath $stagingDirectory -Recurse -Force
    Remove-Item -LiteralPath $stagingMarker -Force
    if ($removeArchiveAfterInstall) {
        Remove-Item -LiteralPath $archivePath -Force
    }
    $webuiScript = Join-Path $trainerDirectory 'go-webui.bat'
    if (-not (Test-Path -LiteralPath $webuiScript -PathType Leaf)) {
        throw 'GPT-SoVITS 整合包已解压，但启动器未能就位。'
    }
}

if ($Mode -ne 'Training') {
    $studioPython = @(
        (Join-Path $TrainerDirectory 'runtime/python.exe'),
        (Join-Path $TrainerDirectory 'python.exe'),
        (Join-Path $TrainerDirectory 'venv/Scripts/python.exe')
    ) | Where-Object { Test-Path -LiteralPath $_ -PathType Leaf } | Select-Object -First 1
    $studioScript = Join-Path $ApplicationDirectory 'voice-tools/gpt_sovits_training_studio.py'
    if ($null -eq $studioPython) {
        throw 'GPT-SoVITS 整合包缺少可运行训练工作室的 Python 环境。'
    }
    if (-not (Test-Path -LiteralPath $studioScript -PathType Leaf)) {
        throw '应用缺少 GPT-SoVITS 训练工作室脚本，请重新安装完整版本。'
    }
    $env:PYTHONIOENCODING = 'utf-8'
    & $studioPython $studioScript --trainer-dir $TrainerDirectory --character $CharacterId `
        --action ensure-inference
    if ($LASTEXITCODE -ne 0) {
        exit $LASTEXITCODE
    }

    $studioActions = @{
        'PrepareData' = 'prepare'
        'FormatDataset' = 'format'
        'TrainSoVITS' = 'sovits'
        'TrainGPT' = 'gpt'
        'TrainAll' = 'all'
    }
    if ($studioActions.ContainsKey($Mode)) {
        if ($Mode -ne 'PrepareData') {
            Stop-StudyVoiceService -CheckProgress 3 -StopProgress 4 -DoneProgress 6 `
                -QuietWhenMissing
        }
        $studioArguments = @(
            '--trainer-dir', $TrainerDirectory,
            '--character', $CharacterId,
            '--action', $studioActions[$Mode],
            '--batch-size', "$SovitsBatch",
            '--epochs', "$SovitsEpochs",
            '--lora-rank', "$LoraRank",
            '--save-every', "$SaveEvery",
            '--gpt-batch-size', "$GptBatch",
            '--gpt-epochs', "$GptEpochs",
            '--gpt-save-every', "$GptSaveEvery"
        )
        if ($GradientCheckpoint) {
            $studioArguments += '--grad-checkpoint'
        }
        if ($LowVram) {
            $studioArguments += '--low-vram'
        }
        & $studioPython $studioScript @studioArguments
        if ($LASTEXITCODE -ne 0) {
            exit $LASTEXITCODE
        }
        exit 0
    }

    if ($Mode -eq 'ApplyWeights' -or $Mode -eq 'RestoreZeroShot') {
        Stop-StudyVoiceService -CheckProgress 10 -StopProgress 20 -DoneProgress 30 `
            -QuietWhenMissing
        $weightArguments = @(
            '--trainer-dir', $TrainerDirectory,
            '--character', $CharacterId,
            '--action', 'apply-weights'
        )
        if ($Mode -eq 'ApplyWeights') {
            if ([string]::IsNullOrWhiteSpace($GptWeight) -or
                [string]::IsNullOrWhiteSpace($SovitsWeight)) {
                throw '请同时选择 GPT 与 SoVITS 权重。'
            }
            $weightArguments += @(
                '--weight-mode', 'v3',
                '--gpt-weight', $GptWeight,
                '--sovits-weight', $SovitsWeight
            )
        } else {
            $weightArguments += @('--weight-mode', 'zero-shot')
        }
        & $studioPython $studioScript @weightArguments
        if ($LASTEXITCODE -ne 0) {
            exit $LASTEXITCODE
        }
        if (-not (Test-LocalTcpPort $Port)) {
            Write-TrainerStage 70 '权重配置已写入，正在重启本机语音服务…'
        }
    }
}

if ($Mode -eq 'Training') {
    $datasetDirectory = Join-Path $trainerDirectory "GPT_SoVITS/dataset/StudyCompanion/$CharacterId"
    Write-TrainerStage 72 "正在准备 $CharacterId 的本机训练数据…"
    & $voicePython $prepareScript --index $VoiceIndex --output $datasetDirectory `
        --decoder $voiceDecoder --character $CharacterId
    if ($LASTEXITCODE -ne 0) {
        throw "角色训练数据准备失败，Python 退出码 $LASTEXITCODE。"
    }

    $manifest = @{
        source = 'RVC-Boss/GPT-SoVITS official Windows package'
        package = 'GPT-SoVITS-v3lora-20250228'
        character = $CharacterId
        dataset = "GPT_SoVITS/dataset/StudyCompanion/$CharacterId/dataset.list"
        preparedAtUtc = [DateTime]::UtcNow.ToString('o')
    }
    $manifestPath = Join-Path $datasetDirectory 'studycompanion-training.json'
    $manifest | ConvertTo-Json -Depth 3 | Set-Content -LiteralPath $manifestPath -Encoding UTF8

    $webuiSource = Join-Path $trainerDirectory 'webui.py'
    if (-not (Test-Path -LiteralPath $webuiSource -PathType Leaf)) {
        throw 'GPT-SoVITS 整合包缺少 WebUI 源码。'
    }
    $webuiText = [System.IO.File]::ReadAllText($webuiSource, [System.Text.Encoding]::UTF8)
    $defaultDataset = 'value=r"D:\RVC1006\GPT-SoVITS\raw\xxx.list",'
    $datasetDefault = 'value=os.environ.get("STUDYCOMPANION_DATASET_LIST", r"D:\RVC1006\GPT-SoVITS\raw\xxx.list"),'
    if ($webuiText.Contains($defaultDataset)) {
        $webuiText = $webuiText.Replace($defaultDataset, $datasetDefault)
    } elseif (-not $webuiText.Contains('STUDYCOMPANION_DATASET_LIST')) {
        throw '这个 GPT-SoVITS 版本没有可识别的训练标注框，无法自动填入项目训练数据。'
    }
    $experimentPattern = '(label=i18n\("\*实验/模型名"\),\s*value=)"xxx"'
    if ([System.Text.RegularExpressions.Regex]::IsMatch($webuiText, $experimentPattern)) {
        $webuiText = [System.Text.RegularExpressions.Regex]::Replace(
            $webuiText, $experimentPattern,
            '$1os.environ.get("STUDYCOMPANION_EXPERIMENT", "StudyCompanion")', 1)
    }
    $webuiSourceEncoding = [System.Text.UTF8Encoding]::new($false)
    [System.IO.File]::WriteAllText($webuiSource, $webuiText, $webuiSourceEncoding)

    Write-Output "训练清单已生成：$datasetDirectory\dataset.list"
    Write-TrainerStage 94 '正在启动 GPT-SoVITS WebUI…'
    $env:STUDYCOMPANION_DATASET_LIST = Join-Path $datasetDirectory 'dataset.list'
    $env:STUDYCOMPANION_EXPERIMENT = "StudyCompanion_$CharacterId"
    Start-Process -FilePath $webuiScript -WorkingDirectory $trainerDirectory
    Write-TrainerStage 100 'WebUI 已启动。首次载入模型时请等待页面完成加载。'
    return
}


if (Test-LocalTcpPort $Port) {
    if (Test-GptSoVitsApi $Port) {
        Write-TrainerStage 100 "本机 $Port 端口已有 GPT-SoVITS 服务，可直接使用零样本语音。"
        return
    }
    throw "本机 $Port 端口已被其他程序占用，请关闭它或更换 GPT-SoVITS 服务端口。"
}

$apiScript = Join-Path $trainerDirectory 'api_v2.py'
$inferenceConfig = Join-Path $trainerDirectory 'GPT_SoVITS/configs/tts_infer.yaml'
if (-not (Test-Path -LiteralPath $apiScript -PathType Leaf) -or
    -not (Test-Path -LiteralPath $inferenceConfig -PathType Leaf)) {
    throw 'GPT-SoVITS 整合包缺少 api_v2.py 或推理配置，请重新安装。'
}
$packagePython = @(
    (Join-Path $trainerDirectory 'runtime/python.exe'),
    (Join-Path $trainerDirectory 'python.exe'),
    (Join-Path $trainerDirectory 'venv/Scripts/python.exe')
) | Where-Object { Test-Path -LiteralPath $_ -PathType Leaf } | Select-Object -First 1
if ($null -eq $packagePython) {
    throw 'GPT-SoVITS 整合包缺少可运行 API 服务的 Python 环境。'
}

$logDirectory = Join-Path $trainerDirectory 'studycompanion-logs'
New-Item -ItemType Directory -Path $logDirectory -Force | Out-Null
$apiLog = Join-Path $logDirectory 'zero-shot-service.out.log'
$apiErrorLog = Join-Path $logDirectory 'zero-shot-service.err.log'
Write-TrainerStage 72 "正在启动本机零样本语音服务（127.0.0.1:$Port）…"
$apiProcess = Start-Process -FilePath $packagePython -ArgumentList @(
    'api_v2.py', '-a', '127.0.0.1', '-p', "$Port",
    '-c', 'GPT_SoVITS/configs/tts_infer.yaml'
) -WorkingDirectory $trainerDirectory -WindowStyle Hidden -PassThru `
    -RedirectStandardOutput $apiLog -RedirectStandardError $apiErrorLog

for ($elapsed = 0; $elapsed -lt $StartupTimeoutSeconds; $elapsed++) {
    Start-Sleep -Seconds 1
    if ((Test-LocalTcpPort $Port) -and (Test-GptSoVitsApi $Port)) {
        Write-TrainerStage 100 "本机零样本服务已就绪：http://127.0.0.1:$Port/tts"
        return
    }
    $apiProcess.Refresh()
    if ($apiProcess.HasExited) {
        $detail = (Get-Content -LiteralPath $apiErrorLog -Tail 12 -ErrorAction SilentlyContinue) -join "`n"
        if ([string]::IsNullOrWhiteSpace($detail)) {
            $detail = (Get-Content -LiteralPath $apiLog -Tail 12 -ErrorAction SilentlyContinue) -join "`n"
        }
        throw "GPT-SoVITS 零样本服务启动失败，退出码 $($apiProcess.ExitCode)。$detail"
    }
    if ($elapsed -gt 0 -and $elapsed % 15 -eq 0) {
        $progress = [Math]::Min(96, 72 + [int]($elapsed * 24 / $StartupTimeoutSeconds))
        Write-TrainerStage $progress '服务正在载入模型，请稍候…'
    }
}

throw "GPT-SoVITS 零样本服务在 $StartupTimeoutSeconds 秒内没有完成启动。请查看 $apiErrorLog。"
