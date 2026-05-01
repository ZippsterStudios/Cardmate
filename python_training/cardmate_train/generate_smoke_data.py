from __future__ import annotations

import argparse
import json
import random
from pathlib import Path

from .constants import CARDMATE_INPUT_SIZE, CARDMATE_MOVE_SPACE_SIZE


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Generate fake Cardmate training data for pipeline checks."
    )
    parser.add_argument("--out", type=Path, required=True)
    parser.add_argument("--examples", type=int, default=256)
    parser.add_argument("--seed", type=int, default=1)
    args = parser.parse_args()

    args.out.parent.mkdir(parents=True, exist_ok=True)
    rng = random.Random(args.seed)
    with args.out.open("w", encoding="utf-8") as target:
        for _ in range(args.examples):
            legal_moves = rng.sample(
                range(CARDMATE_MOVE_SPACE_SIZE),
                k=rng.randint(2, 24),
            )
            move_index = rng.choice(legal_moves)
            state = [0.0] * CARDMATE_INPUT_SIZE
            for index in rng.sample(range(CARDMATE_INPUT_SIZE), k=32):
                state[index] = 1.0
            target.write(
                json.dumps(
                    {
                        "state": state,
                        "move_index": move_index,
                        "legal_moves": legal_moves,
                        "value_target": rng.choice([-1.0, 0.0, 1.0]),
                    }
                )
                + "\n"
            )

    print(f"Wrote {args.examples} fake examples to {args.out}")


if __name__ == "__main__":
    main()

