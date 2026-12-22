param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('install', 'uninstall')]
    [string]$Mode,
    [Alias('ModDir')]
    [string]$TargetDir = ''
)

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$dllName  = 'erdtree_tower_preview_v146.dll'
$zipUrl   = 'https://github.com/tyh050828/erdtree-tower-shadowblade-sekiro/releases/download/full-patch-2.6.1-v146/ErdtreeTower-2.6.1-v146-Shadowblade-Sekiro.zip'
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)

function Test-ModDir([string]$dir) {
    if ([string]::IsNullOrWhiteSpace($dir) -or -not (Test-Path -LiteralPath $dir)) { return $false }
    return (Test-Path -LiteralPath (Join-Path $dir $dllName) -PathType Leaf)
}

function Find-ModDir {
    $candidates = New-Object System.Collections.Generic.List[string]
    foreach ($base in @($repoRoot, (Split-Path -Parent $repoRoot), (Split-Path -Parent (Split-Path -Parent $repoRoot)))) {
        if (-not [string]::IsNullOrWhiteSpace($base)) { [void]$candidates.Add($base) }
    }
    $steamRoots = New-Object System.Collections.Generic.List[string]
    try {
        $reg = Get-ItemProperty -Path 'HKCU:\Software\Valve\Steam' -Name 'SteamPath' -ErrorAction SilentlyContinue
        if ($reg -and -not [string]::IsNullOrWhiteSpace($reg.SteamPath)) {
            [void]$steamRoots.Add(($reg.SteamPath -replace '/', '\'))
        }
    } catch {}
    foreach ($drive in (Get-PSDrive -PSProvider FileSystem | Select-Object -ExpandProperty Root)) {
        foreach ($sub in @('Steam', 'SteamLibrary', 'Games\Steam', 'APP\Game\steam', 'Program Files (x86)\Steam', 'Program Files\Steam')) {
            $p = Join-Path $drive $sub
            if (Test-Path -LiteralPath $p) { [void]$steamRoots.Add($p) }
        }
    }
    foreach ($sr in ($steamRoots | Select-Object -Unique)) {
        $modParent = Join-Path $sr 'steamapps\common\ELDEN RING\MOD'
        if (Test-Path -LiteralPath $modParent) {
            Get-ChildItem -LiteralPath $modParent -Directory -ErrorAction SilentlyContinue | ForEach-Object {
                [void]$candidates.Add($_.FullName)
            }
        }
    }
    foreach ($c in ($candidates | Select-Object -Unique)) {
        if (Test-ModDir $c) { return $c }
    }
    return ''
}

if (Get-Process -Name 'eldenring' -ErrorAction SilentlyContinue) {
    Write-Host '[错误] 检测到 eldenring.exe 正在运行，请先完全关闭游戏再执行操作！' -ForegroundColor Red
    exit 1
}

if ([string]::IsNullOrWhiteSpace($TargetDir)) {
    $TargetDir = Find-ModDir
}

while (-not (Test-ModDir $TargetDir)) {
    Write-Host "未自动定位到 2.6.1 正式版模组目录（需包含 $dllName）。" -ForegroundColor Yellow
    $TargetDir = Read-Host '请输入黄金树爬塔 2.6.1 (v146) 模组目录完整路径（留空取消）'
    if ([string]::IsNullOrWhiteSpace($TargetDir)) {
        Write-Host '已取消操作。'
        exit 1
    }
    $TargetDir = $TargetDir.Trim().Trim('"')
}

if ($Mode -eq 'uninstall') {
    $backupDir   = Join-Path $TargetDir 'backup-shadowblade-sekiro-orig'
    $backupFiles = Join-Path $backupDir 'files'
    $addedLog    = Join-Path $backupDir 'added-files.txt'
    if (-not (Test-Path -LiteralPath $backupDir)) {
        Write-Host "[错误] 未找到安装记录目录：$backupDir，无法自动卸载。" -ForegroundColor Red
        exit 1
    }
    if (Test-Path -LiteralPath $addedLog -PathType Leaf) {
        foreach ($rel in [System.IO.File]::ReadAllLines($addedLog, $utf8NoBom)) {
            if ([string]::IsNullOrWhiteSpace($rel)) { continue }
            $dst = Join-Path $TargetDir $rel
            if (Test-Path -LiteralPath $dst -PathType Leaf) { Remove-Item -LiteralPath $dst -Force }
        }
    }
    if (Test-Path -LiteralPath $backupFiles) {
        foreach ($bf in (Get-ChildItem -LiteralPath $backupFiles -Recurse -File)) {
            $rel = $bf.FullName.Substring($backupFiles.Length + 1)
            $dst = Join-Path $TargetDir $rel
            $dstParent = Split-Path -Parent $dst
            if (-not (Test-Path -LiteralPath $dstParent)) { New-Item -ItemType Directory -Force -Path $dstParent | Out-Null }
            Copy-Item -LiteralPath $bf.FullName -Destination $dst -Force
        }
    }
    Remove-Item -LiteralPath $backupDir -Recurse -Force -ErrorAction SilentlyContinue
    Write-Host '[完成] 已还原原版文件并卸载影刃 · 只狼弹刀重做补丁。' -ForegroundColor Green
    exit 0
}

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$tempRoot = Join-Path $env:TEMP ('shadowblade-v146-' + [guid]::NewGuid().ToString('N'))
$zipPath  = Join-Path $tempRoot 'patch.zip'
$extDir   = Join-Path $tempRoot 'extract'
try {
    New-Item -ItemType Directory -Force -Path $extDir | Out-Null
    Write-Host '正在从 GitHub 下载「影刃 · 只狼弹刀重做 (2.6.1 v146)」完整补丁包...' -ForegroundColor Cyan
    Invoke-WebRequest -Uri $zipUrl -OutFile $zipPath -UseBasicParsing
    Write-Host '正在解压补丁包...' -ForegroundColor Cyan
    Expand-Archive -LiteralPath $zipPath -DestinationPath $extDir -Force
    $tool = Join-Path $extDir 'patch-tool.ps1'
    if (-not (Test-Path -LiteralPath $tool -PathType Leaf)) {
        throw '补丁包内未找到 patch-tool.ps1'
    }
    & $tool -Mode install -TargetDir $TargetDir
} finally {
    if (Test-Path -LiteralPath $tempRoot) {
        Remove-Item -LiteralPath $tempRoot -Recurse -Force -ErrorAction SilentlyContinue
    }
}