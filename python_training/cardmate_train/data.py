from __future__ import annotations

import json
from dataclasses import dataclass
from pathlib import Path
from typing import Any, Iterable

import torch
from torch.utils.data import Dataset

from .constants import CARDMATE_INPUT_SIZE, CARDMATE_MOVE_SPACE_SIZE


@dataclass(frozen=True)
class TrainingExample:
    state: list[float]
    move_index: int
    value_target: float
    legal_moves: list[int] | None = None


class CardmateJsonlDataset(Dataset[TrainingExample]):
    def __init__(self, path: Path) -> None:
        self.path = path
        self.examples = list(read_examples(path))
        if not self.examples:
            raise ValueError(f"No training examples found in {path}")

    def __len__(self) -> int:
        return len(self.examples)

    def __getitem__(self, index: int) -> TrainingExample:
        return self.examples[index]


def read_examples(path: Path) -> Iterable[TrainingExample]:
    with path.open("r", encoding="utf-8") as source:
        for line_number, line in enumerate(source, start=1):
            stripped = line.strip()
            if not stripped:
                continue
            yield parse_example(json.loads(stripped), path, line_number)


def parse_example(
    payload: dict[str, Any],
    path: Path,
    line_number: int,
) -> TrainingExample:
    state = [float(value) for value in payload["state"]]
    if len(state) != CARDMATE_INPUT_SIZE:
        raise ValueError(
            f"{path}:{line_number} has state length {len(state)}, "
            f"expected {CARDMATE_INPUT_SIZE}"
        )

    move_index = int(payload["move_index"])
    if move_index < 0 or move_index >= CARDMATE_MOVE_SPACE_SIZE:
        raise ValueError(f"{path}:{line_number} move_index is out of range")

    value_target = float(payload["value_target"])
    if value_target < -1 or value_target > 1:
        raise ValueError(f"{path}:{line_number} value_target must be in [-1, 1]")

    legal_moves = payload.get("legal_moves")
    if legal_moves is not None:
        legal_moves = [int(index) for index in legal_moves]
        if move_index not in legal_moves:
            raise ValueError(
                f"{path}:{line_number} move_index must be included in legal_moves"
            )

    return TrainingExample(
        state=state,
        move_index=move_index,
        value_target=value_target,
        legal_moves=legal_moves,
    )


def collate_examples(
    examples: list[TrainingExample],
) -> tuple[torch.Tensor, torch.Tensor, torch.Tensor, torch.Tensor | None]:
    states = torch.tensor([example.state for example in examples], dtype=torch.float32)
    move_indexes = torch.tensor(
        [example.move_index for example in examples], dtype=torch.long
    )
    value_targets = torch.tensor(
        [example.value_target for example in examples], dtype=torch.float32
    )

    if not any(example.legal_moves is not None for example in examples):
        return states, move_indexes, value_targets, None

    legal_mask = torch.zeros(
        (len(examples), CARDMATE_MOVE_SPACE_SIZE),
        dtype=torch.bool,
    )
    for row, example in enumerate(examples):
        legal_moves = example.legal_moves or [example.move_index]
        legal_mask[row, legal_moves] = True

    return states, move_indexes, value_targets, legal_mask

