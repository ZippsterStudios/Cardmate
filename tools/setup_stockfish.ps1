param(
    [string]$Variant = "stockfish-windows-x86-64-avx2.zip"
)

$ErrorActionPreference = "Stop"

$RepoRoot = Resolve-Path (Join-Path $PSScriptRoot "..")
$InstallDir = Join-Path $RepoRoot "tools\stockfish"
$ArchivePath = Join-Path $InstallDir $Variant

New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null

$Release = Invoke-RestMethod `
    -Uri "https://api.github.com/repos/official-stockfish/Stockfish/releases/latest" `
    -Headers @{ "User-Agent" = "CardmateTrainer" }

$Asset = $Release.assets | Where-Object { $_.name -eq $Variant } | Select-Object -First 1
if ($null -eq $Asset) {
    throw "Could not find Stockfish release asset: $Variant"
}

Invoke-WebRequest -Uri $Asset.browser_download_url -OutFile $ArchivePath
Expand-Archive -LiteralPath $ArchivePath -DestinationPath $InstallDir -Force

$Engine = Get-ChildItem -Path $InstallDir -Recurse -Filter "*.exe" |
    Where-Object { $_.Name -like "stockfish*.exe" } |
    Select-Object -First 1

if ($null -eq $Engine) {
    throw "Downloaded archive did not contain a Stockfish executable."
}

Write-Output $Engine.FullName
