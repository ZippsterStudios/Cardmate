from __future__ import annotations

import argparse
import random
from pathlib import Path

import torch
import torch.nn.functional as functional
from torch.utils.data import DataLoader

from .checkpoints import (
    difficulty_for_epoch,
    load_dart_checkpoint,
    promote_difficulty_checkpoint,
    save_epoch_checkpoint,
)
from .data import CardmateJsonlDataset, collate_examples
from .model import CardmateNet, ModelSizes


def main() -> None:
    args = _parse_args()
    _set_seed(args.seed)

    dataset = CardmateJsonlDataset(args.data)
    loader = DataLoader(
        dataset,
        batch_size=args.batch_size,
        shuffle=True,
        collate_fn=collate_examples,
    )

    device = torch.device(args.device)
    model = _build_model(args).to(device)
    optimizer = torch.optim.AdamW(
        model.parameters(),
        lr=args.learning_rate,
        weight_decay=args.weight_decay,
    )

    args.out.mkdir(parents=True, exist_ok=True)
    for epoch in range(1, args.epochs + 1):
        metrics = _train_epoch(
            model=model,
            loader=loader,
            optimizer=optimizer,
            device=device,
            value_loss_weight=args.value_loss_weight,
        )
        torch_path, dart_path = save_epoch_checkpoint(
            model=model,
            optimizer=optimizer,
            out_dir=args.out,
            epoch=epoch,
            metrics=metrics,
        )

        difficulty = difficulty_for_epoch(epoch, args.epochs)
        if difficulty is not None:
            promote_difficulty_checkpoint(
                out_dir=args.out,
                difficulty=difficulty,
                epoch=epoch,
                torch_path=torch_path,
                dart_path=dart_path,
                metrics=metrics,
            )

        print(
            f"epoch={epoch} "
            f"loss={metrics['loss']:.4f} "
            f"policy={metrics['policy_loss']:.4f} "
            f"value={metrics['value_loss']:.4f}"
        )


def _parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="Train a Cardmate AI model.")
    parser.add_argument("--data", type=Path, required=True)
    parser.add_argument("--out", type=Path, required=True)
    parser.add_argument("--epochs", type=int, default=30)
    parser.add_argument("--batch-size", type=int, default=256)
    parser.add_argument("--hidden-size", type=int, default=128)
    parser.add_argument("--learning-rate", type=float, default=0.001)
    parser.add_argument("--weight-decay", type=float, default=0.0001)
    parser.add_argument("--value-loss-weight", type=float, default=0.25)
    parser.add_argument("--seed", type=int, default=1)
    parser.add_argument("--device", default="cpu")
    parser.add_argument("--init-dart-checkpoint", type=Path)
    return parser.parse_args()


def _set_seed(seed: int) -> None:
    random.seed(seed)
    torch.manual_seed(seed)


def _build_model(args: argparse.Namespace) -> CardmateNet:
    if args.init_dart_checkpoint is not None:
        return load_dart_checkpoint(args.init_dart_checkpoint)
    return CardmateNet(ModelSizes(hidden_size=args.hidden_size))


def _train_epoch(
    *,
    model: CardmateNet,
    loader: DataLoader,
    optimizer: torch.optim.Optimizer,
    device: torch.device,
    value_loss_weight: float,
) -> dict[str, float]:
    model.train()
    total_loss = 0.0
    total_policy_loss = 0.0
    total_value_loss = 0.0
    batches = 0

    for states, move_indexes, value_targets, legal_mask in loader:
        states = states.to(device)
        move_indexes = move_indexes.to(device)
        value_targets = value_targets.to(device)
        if legal_mask is not None:
            legal_mask = legal_mask.to(device)

        policy_logits, values = model(states)
        if legal_mask is not None:
            policy_logits = policy_logits.masked_fill(~legal_mask, -1.0e9)

        policy_loss = functional.cross_entropy(policy_logits, move_indexes)
        value_loss = functional.mse_loss(values, value_targets)
        loss = policy_loss + value_loss * value_loss_weight

        optimizer.zero_grad(set_to_none=True)
        loss.backward()
        torch.nn.utils.clip_grad_norm_(model.parameters(), max_norm=5.0)
        optimizer.step()

        total_loss += float(loss.item())
        total_policy_loss += float(policy_loss.item())
        total_value_loss += float(value_loss.item())
        batches += 1

    return {
        "loss": total_loss / batches,
        "policy_loss": total_policy_loss / batches,
        "value_loss": total_value_loss / batches,
    }


if __name__ == "__main__":
    main()

