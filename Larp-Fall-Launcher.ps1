param(
    [string]$GameDir,
    [switch]$InstallOnly,
    [switch]$Intro,
    [switch]$CheckOnly
)
$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSHOME 'Modules\Microsoft.PowerShell.Utility\Microsoft.PowerShell.Utility.psd1')
$release = Join-Path $PSScriptRoot 'release'
$settings = Join-Path $release 'data\7952987A\settings.ini'
$config = Join-Path $release 'game-dir.txt'
$required = @(
    'bin\larp.exe', 'bin\d3d12.dll', 'bin\D3D12\D3D12Core.dll',
    'bin\SDL3.dll', 'bin\launch.ps1', 'options.ini',
    'presets\rdna1-8gb\settings.ini', 'bin\meshemu\tools\meshemu-conv.exe', 'bin\meshemu\tools\dxcompiler.dll'
)

function Find-GameFolder([string]$Folder) {
    if (-not $Folder) { return }
    $item = Get-Item -LiteralPath $Folder.Trim().Trim('"') -ErrorAction SilentlyContinue
    if ($item -is [IO.DirectoryInfo] -and
        (Test-Path -LiteralPath (Join-Path $item.FullName 'game_scarlett_master.exe') -PathType Leaf)) {
        return $item.FullName
    }
}
function Select-GameFolder {
    Add-Type -AssemblyName System.Windows.Forms
    $dialog = [Windows.Forms.OpenFileDialog]::new()
    try {
        $dialog.Title = 'Selecione o executavel do GTA VI'
        $dialog.Filter = 'Executavel do jogo (game_scarlett_master.exe)|game_scarlett_master.exe'
        $dialog.CheckFileExists = $true
        $dialog.RestoreDirectory = $true
        if ($dialog.ShowDialog() -eq [Windows.Forms.DialogResult]::OK) {
            if ([IO.Path]::GetFileName($dialog.FileName) -ne 'game_scarlett_master.exe') {
                throw 'Selecione o arquivo game_scarlett_master.exe.'
            }
            return Find-GameFolder (Split-Path -Parent $dialog.FileName)
        }
    } finally {
        $dialog.Dispose()
    }
}
try {
    if ($InstallOnly -and $CheckOnly) { throw 'Use -InstallOnly ou -CheckOnly separadamente.' }
    $missing = @($required | Where-Object {
        -not (Test-Path -LiteralPath (Join-Path $release $_) -PathType Leaf)
    })
    if ($missing.Count) {
        throw ('Pacote incompleto. Extraia o ZIP inteiro. Arquivos ausentes: ' + ($missing -join ', '))
    }
    if ($GameDir) {
        $folder = Find-GameFolder $GameDir
        if (-not $folder) { throw 'A pasta indicada precisa conter game_scarlett_master.exe.' }
    } elseif (Test-Path -LiteralPath $config -PathType Leaf) {
        $folder = Find-GameFolder (Get-Content -LiteralPath $config -TotalCount 1)
    }
    if (-not $folder -and -not $CheckOnly -and -not $InstallOnly) {
        $folder = Select-GameFolder
        if (-not $folder) { exit 0 }
    }
    if (-not $folder -and -not $InstallOnly) {
        throw 'Selecione uma pasta valida usando series-x.cmd ou informe -GameDir.'
    }

    if ($InstallOnly) {
        Write-Host "Core pronto em $release"
        exit 0
    }

    if ($CheckOnly) {
        Write-Host "Pacote e pasta do jogo conferidos: $folder"
        exit 0
    }

    $gameFolder = Join-Path $folder 'game_scarlett_master.exe'
    if (-not (Test-Path -LiteralPath $settings -PathType Leaf)) {
        [IO.Directory]::CreateDirectory((Split-Path -Parent $settings)) | Out-Null
        $preset = [IO.File]::ReadAllText((Join-Path $release 'presets\rdna1-8gb\settings.ini'))
        $fsr = Join-Path $release 'bin\fsr'
        if (-not (Test-Path -LiteralPath (Join-Path $fsr 'amd_fidelityfx_upscaler_dx12.dll') -PathType Leaf) -or
            -not (Test-Path -LiteralPath (Join-Path $fsr 'amd_fidelityfx_loader_dx12.dll') -PathType Leaf)) {
            $preset = $preset -replace '(?m)^upscaler = fsr\b', 'upscaler = off'
            $preset = $preset -replace '(?m)^frame_generation = 2x\b', 'frame_generation = off'
        } elseif (-not (Test-Path -LiteralPath (Join-Path $fsr 'amd_fidelityfx_framegeneration_dx12.dll') -PathType Leaf)) {
            $preset = $preset -replace '(?m)^frame_generation = 2x\b', 'frame_generation = off'
        }
        $stream = [IO.File]::Open($settings, [IO.FileMode]::CreateNew)
        try {
            $bytes = [Text.Encoding]::UTF8.GetBytes($preset)
            $stream.Write($bytes, 0, $bytes.Length)
        } finally {
            $stream.Dispose()
        }
    }
    Set-Content -LiteralPath $config -Value $folder -Encoding UTF8
    Write-Host "Jogo: $gameFolder"
    Write-Host ("Log: " + (Join-Path $release 'logs\play.log'))
    & (Join-Path $release 'bin\launch.ps1') -Intro:$Intro
    exit $LASTEXITCODE
} catch {
    Write-Host $_.Exception.Message -ForegroundColor Red
    exit 1
}