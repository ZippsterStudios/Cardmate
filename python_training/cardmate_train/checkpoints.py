from __future__ import annotations

import json
import math
import shutil
from pathlib import Path
from typing import Any

import torch

from .model import CardmateNet


def load_dart_checkpoint(path: Path) -> CardmateNet:
    with path.open("r", encoding="utf-8") as source:
        return CardmateNet.from_dart_json(json.load(source))


def save_epoch_checkpoint(
    model: CardmateNet,
    optimizer: torch.optim.Optimizer,
    out_dir: Path,
    epoch: int,
    metrics: dict[str, float],
) -> tuple[Path, Path]:
    out_dir.mkdir(parents=True, exist_ok=True)
    torch_path = out_dir / f"epoch_{epoch:04d}.pt"
    dart_path = out_dir / f"epoch_{epoch:04d}_dart.json"

    torch.save(
        {
            "epoch": epoch,
            "model": model.state_dict(),
            "optimizer": optimizer.state_dict(),
            "sizes": model.sizes.__dict__,
            "metrics": metrics,
        },
        torch_path,
    )

    save_dart_json(model, dart_path)
    return torch_path, dart_path


def save_dart_json(model: CardmateNet, path: Path) -> None:
    with path.open("w", encoding="utf-8") as target:
        json.dump(model.to_dart_json(), target)


def promote_difficulty_checkpoint(
    out_dir: Path,
    difficulty: str,
    epoch: int,
    torch_path: Path,
    dart_path: Path,
    metrics: dict[str, float],
) -> None:
    shutil.copyfile(torch_path, out_dir / f"{difficulty}.pt")
    shutil.copyfile(dart_path, out_dir / f"{difficulty}_dart.json")
    manifest_path = out_dir / "manifest.json"
    manifest = _read_manifest(manifest_path)
    manifest[difficulty] = {
        "epoch": epoch,
        "torch": f"{difficulty}.pt",
        "dart": f"{difficulty}_dart.json",
        "metrics": metrics,
    }
    with manifest_path.open("w", encoding="utf-8") as target:
        json.dump(manifest, target, indent=2)


def difficulty_for_epoch(epoch: int, total_epochs: int) -> str | None:
    easy_at = max(1, math.ceil(total_epochs * 0.25))
    medium_at = max(1, math.ceil(total_epochs * 0.60))
    if epoch == easy_at:
        return "easy"
    if epoch == medium_at:
        return "medium"
    if epoch == total_epochs:
        return "hard"
    return None


def _read_manifest(path: Path) -> dict[str, Any]:
    if not path.exists():
        return {}
    with path.open("r", encoding="utf-8") as source:
        return json.load(source)
