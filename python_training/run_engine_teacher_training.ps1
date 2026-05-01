param(
    [string]$EnginePath = "",
    [int]$Games = 200,
    [int]$MaxTurns = 80,
    [int]$Depth = 8,
    [int]$Epochs = 40,
    [int]$BatchSize = 512,
    [int]$Seed = 5150
)

$ErrorActionPreference = "Stop"

$RepoRoot = Resolve-Path (Join-Path $PSScriptRoot "..")
if ([string]::IsNullOrWhiteSpace($EnginePath)) {
    $EnginePath = & (Join-Path $RepoRoot "tools\setup_stockfish.ps1")
}

$RunName = "engine_teacher_$Seed"
$DataPath = Join-Path $RepoRoot "python_training\data\$RunName.jsonl"
$OutDir = Join-Path $RepoRoot "python_training\checkpoints\$RunName"

Set-Location $RepoRoot

dart run bin\export_engine_teacher_jsonl.dart `
    --engine $EnginePath `
    --out $DataPath `
    --games $Games `
    --phase full `
    --max-turns $MaxTurns `
    --depth $Depth `
    --seed $Seed `
    --report-every 10

Set-Location (Join-Path $RepoRoot "python_training")

python -u -m cardmate_train.train `
    --data "data\$RunName.jsonl" `
    --out "checkpoints\$RunName" `
    --epochs $Epochs `
    --batch-size $BatchSize `
    --hidden-size 128 `
    --learning-rate 0.0008 `
    --weight-decay 0.0001 `
    --value-loss-weight 0.35 `
    --seed $Seed `
    --device cuda
