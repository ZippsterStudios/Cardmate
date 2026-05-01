param(
    [int]$Games = 3000,
    [int]$MaxTurns = 120,
    [int]$Epochs = 80,
    [int]$BatchSize = 1024,
    [int]$Seed = 4242
)

$ErrorActionPreference = "Stop"

$RepoRoot = Resolve-Path (Join-Path $PSScriptRoot "..")
$RunName = "serious_full_$Seed"
$DataPath = Join-Path $RepoRoot "python_training\data\$RunName.jsonl"
$OutDir = Join-Path $RepoRoot "python_training\checkpoints\$RunName"
$InitialModel = Join-Path $RepoRoot "checkpoints\full_training\iteration_20.json"

Set-Location $RepoRoot

dart run bin\export_self_play_jsonl.dart `
    --out $DataPath `
    --games $Games `
    --phase full `
    --max-turns $MaxTurns `
    --temperature 1.15 `
    --seed $Seed `
    --init-dart-checkpoint $InitialModel `
    --report-every 100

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
