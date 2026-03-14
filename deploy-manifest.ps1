param(
    [Parameter(Mandatory = $true)]
    [string]$LevelManifest
)

$ErrorActionPreference = 'Stop'

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$sourcePath = Join-Path $projectRoot $LevelManifest
$targetPath = Join-Path $projectRoot 'site.pp'
$backupPath = Join-Path $projectRoot 'site.pp.bak'

if (-not (Test-Path $sourcePath)) {
    throw "Manifest not found: $sourcePath"
}

if (Test-Path $targetPath) {
    Copy-Item -Path $targetPath -Destination $backupPath -Force
    Write-Host "Backed up existing site.pp to site.pp.bak" -ForegroundColor DarkYellow
}

Copy-Item -Path $sourcePath -Destination $targetPath -Force
Write-Host "Deployment complete: $LevelManifest -> site.pp" -ForegroundColor Green
Write-Host "Run on Windows Agent (Admin): puppet agent -t" -ForegroundColor Cyan
