param(
    [Parameter(Mandatory = $true)][string]$Destination,
    [Parameter(Mandatory = $true)][string]$PythonArchive,
    [Parameter(Mandatory = $true)][string]$PipWheel,
    [Parameter(Mandatory = $true)][string]$RerankerModel
)

$ErrorActionPreference = 'Stop'
$Destination = [IO.Path]::GetFullPath($Destination)
$parent = [IO.Path]::GetDirectoryName($Destination)
if (-not $parent -or [IO.Path]::GetPathRoot($Destination) -eq $parent) {
    throw 'Select a runtime directory below the build directory.'
}
$bridge = Join-Path $PSScriptRoot 'document_ai.py'
$sha256 = [Security.Cryptography.SHA256]::Create()
try {
    $hashes = foreach ($file in @($PSCommandPath, $bridge, $PythonArchive, $PipWheel, $RerankerModel)) {
        $stream = [IO.File]::OpenRead($file)
        try {
            [BitConverter]::ToString($sha256.ComputeHash($stream)).Replace('-', '')
        } finally {
            $stream.Dispose()
        }
    }
    $inputs = $hashes -join ':'
} finally {
    $sha256.Dispose()
}
$marker = Join-Path $Destination '.prepared'
$manifest = Join-Path $Destination '.build-inputs'
if ((Test-Path -LiteralPath $marker -PathType Leaf) -and
    (Test-Path -LiteralPath $manifest -PathType Leaf) -and
    (Get-Content -LiteralPath $manifest -Raw).Trim() -eq $inputs) {
    (Get-Item -LiteralPath $marker -Force).LastWriteTimeUtc = [DateTime]::UtcNow
    return
}
$stage = Join-Path $parent ("ai-" + [guid]::NewGuid().ToString('N').Substring(0, 12))
New-Item -ItemType Directory -Path $stage -Force | Out-Null

function Get-ExtendedPath([string]$path) {
    if ($path.StartsWith('\\')) {
        return '\\?\UNC\' + $path.Substring(2)
    }
    return '\\?\' + $path
}

$mappedDrive = $null
$old = $null
$subst = Join-Path ([Environment]::GetFolderPath('System')) 'subst.exe'
try {
    # Some wheels contain deep paths. A temporary drive alias lets pip unpack
    # them even on Windows installations with long paths disabled.
    $workingStage = $stage
    if ($stage.Length -gt 64) {
        $occupied = [IO.Directory]::GetLogicalDrives()
        foreach ($letter in 90..68) {
            $candidate = [string][char]$letter + ':'
            if (($candidate + '\') -in $occupied) { continue }
            & $subst $candidate $stage
            if (!$LASTEXITCODE) {
                $mappedDrive = $candidate
                $workingStage = $mappedDrive + '\'
                break
            }
        }
        if (!$mappedDrive) {
            throw 'A free drive letter is needed temporarily to install the Python wheels.'
        }
    }
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    [IO.Compression.ZipFile]::ExtractToDirectory($PythonArchive, $workingStage)
    $python = Join-Path $workingStage 'python.exe'
    $site = Join-Path $workingStage 'Lib/site-packages'
    New-Item -ItemType Directory -Path $site -Force | Out-Null
    Set-Content -LiteralPath (Join-Path $workingStage 'python312._pth') -Encoding ASCII -Value @(
        'python312.zip', '.', 'Lib\site-packages', 'import site')
    & $python -m zipfile -e $PipWheel $site
    if ($LASTEXITCODE) { throw 'Could not bootstrap pip.' }

    & $python -m pip install --no-compile --no-warn-script-location --disable-pip-version-check --index-url https://download.pytorch.org/whl/cpu 'torch==2.8.0' 'torchvision==0.23.0'
    if ($LASTEXITCODE) { throw 'Could not install the CPU inference runtime.' }

    $packages = @('docling-slim[standard]==2.159.2', 'rapidocr==3.10.1', 'onnxruntime==1.24.4',
        'tokenizers==0.22.2', 'transformers==4.57.6', 'sounddevice==0.5.1',
        'soundfile==0.13.1', 'faster-whisper==1.1.1')
    & $python -m pip install --no-compile --no-warn-script-location --disable-pip-version-check --index-url https://pypi.org/simple @packages
    if ($LASTEXITCODE) { throw 'Could not install document inference dependencies.' }
    & $python -m pip check
    if ($LASTEXITCODE) { throw 'Document inference dependencies conflict.' }

    Copy-Item -LiteralPath $bridge -Destination $workingStage
    $modelDir = Join-Path $workingStage 'models/bge-reranker-base/onnx'
    New-Item -Path $modelDir -ItemType Directory -Force | Out-Null
    Copy-Item -LiteralPath $RerankerModel -Destination (Join-Path $modelDir 'model.onnx')
    & $python (Join-Path $workingStage 'document_ai.py') prepare
    if ($LASTEXITCODE) { throw 'Could not prepare the local document models.' }
    Set-Content -LiteralPath (Join-Path $stage '.build-inputs') -Value $inputs -Encoding ASCII
    if ($mappedDrive) {
        & $subst $mappedDrive /D
        if ($LASTEXITCODE) { throw 'Could not release the temporary installation drive.' }
        $mappedDrive = $null
    }
    if ((Test-Path -LiteralPath $Destination -PathType Container) -and
        -not (Test-Path -LiteralPath $marker -PathType Leaf)) {
        # CMake can create the parent of the custom command's output in advance.
        # Removing an empty directory is safe and fails if it contains any files.
        [IO.Directory]::Delete((Get-ExtendedPath $Destination), $false)
    }
    if (Test-Path -LiteralPath $Destination) {
        $old = Join-Path $parent ("ai-old-" + [guid]::NewGuid().ToString('N').Substring(0, 12))
        [IO.Directory]::Move((Get-ExtendedPath $Destination), (Get-ExtendedPath $old))
        try {
            [IO.Directory]::Move((Get-ExtendedPath $stage), (Get-ExtendedPath $Destination))
        } catch {
            [IO.Directory]::Move((Get-ExtendedPath $old), (Get-ExtendedPath $Destination))
            throw
        }
    } else {
        [IO.Directory]::Move((Get-ExtendedPath $stage), (Get-ExtendedPath $Destination))
    }
    if ($old) {
        [IO.Directory]::Delete((Get-ExtendedPath $old), $true)
    }
} finally {
    if ($mappedDrive) {
        & $subst $mappedDrive /D
    }
    if ([IO.Directory]::Exists((Get-ExtendedPath $stage))) {
        try {
            [IO.Directory]::Delete((Get-ExtendedPath $stage), $true)
        } catch {
            Write-Warning "Unable to remove the staging directory: $stage"
        }
    }
}
