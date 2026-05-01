# Cardmate Python Training

This folder is the offline training workspace for Cardmate AI models.

The intended flow is:

1. Generate or collect JSONL training examples from Cardmate games.
2. Train a PyTorch model with `cardmate_train.train`.
3. Save epoch checkpoints plus promoted `easy`, `medium`, and `hard` checkpoints.
4. Export Dart-compatible JSON weights that the Flutter app can load.

The model shape matches the current Dart `AiModel`:

- input size: `786`
- hidden layer: configurable, default `128`
- move policy output: `4096`
- value output: `-1..1`

## Setup

```bash
cd python_training
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
pip install -e .
```

On Windows PowerShell:

```powershell
cd python_training
python -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
pip install -e .
```

## Training Data Format

Training examples are newline-delimited JSON. Each line is one position:

```json
{"state":[0,1,0],"move_index":123,"legal_moves":[123,456],"value_target":1}
```

Fields:

- `state`: required list of `786` numbers, using the Dart encoder layout.
- `move_index`: required integer in `0..4095`, the target move.
- `legal_moves`: optional list of legal move indexes. If present, policy logits are masked before loss.
- `value_target`: required number in `[-1, 1]`, from the current player's perspective.

The smoke-data generator creates fake data only for plumbing checks. It does not teach real gameplay.

## Smoke Check

```bash
python -m cardmate_train.generate_smoke_data --out data/smoke.jsonl --examples 256
python -m cardmate_train.train --data data/smoke.jsonl --out checkpoints/smoke --epochs 3 --batch-size 32 --hidden-size 32
```

Expected outputs:

- `checkpoints/smoke/epoch_0001.pt`
- `checkpoints/smoke/epoch_0001_dart.json`
- `checkpoints/smoke/easy.pt`
- `checkpoints/smoke/medium.pt`
- `checkpoints/smoke/hard.pt`
- `checkpoints/smoke/easy_dart.json`
- `checkpoints/smoke/medium_dart.json`
- `checkpoints/smoke/hard_dart.json`
- `checkpoints/smoke/manifest.json`

## Real Training

Once real Cardmate self-play examples are exported to JSONL:

```bash
python -m cardmate_train.train \
  --data data/self_play.jsonl \
  --out checkpoints/full_training \
  --epochs 30 \
  --batch-size 256 \
  --hidden-size 128 \
  --learning-rate 0.001
```

To continue from an existing Dart checkpoint:

```bash
python -m cardmate_train.train \
  --data data/self_play.jsonl \
  --out checkpoints/continued \
  --init-dart-checkpoint ../checkpoints/full_training/iteration_20.json
```

## Stockfish Teacher Training

The stronger training path keeps Cardmate legal-move generation in Dart, then
uses Stockfish as an offline teacher to score each legal Cardmate move.

Install Stockfish into `tools/stockfish`:

```powershell
powershell -ExecutionPolicy Bypass -File ..\tools\setup_stockfish.ps1
```

Generate a small teacher dataset:

```powershell
dart run ..\bin\export_engine_teacher_jsonl.dart `
  --engine ..\tools\stockfish\stockfish\stockfish-windows-x86-64-avx2.exe `
  --out data\engine_teacher.jsonl `
  --games 200 `
  --phase full `
  --max-turns 80 `
  --depth 8
```

Or run export plus training:

```powershell
powershell -ExecutionPolicy Bypass -File .\run_engine_teacher_training.ps1
```
