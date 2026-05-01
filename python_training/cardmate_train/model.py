from __future__ import annotations

from dataclasses import dataclass
from typing import Any

import torch
from torch import nn

from .constants import CARDMATE_INPUT_SIZE, CARDMATE_MOVE_SPACE_SIZE


@dataclass(frozen=True)
class ModelSizes:
    input_size: int = CARDMATE_INPUT_SIZE
    hidden_size: int = 128
    output_size: int = CARDMATE_MOVE_SPACE_SIZE


class CardmateNet(nn.Module):
    def __init__(self, sizes: ModelSizes | None = None) -> None:
        super().__init__()
        self.sizes = sizes or ModelSizes()
        self.hidden = nn.Linear(self.sizes.input_size, self.sizes.hidden_size)
        self.policy = nn.Linear(self.sizes.hidden_size, self.sizes.output_size)
        self.value = nn.Linear(self.sizes.hidden_size, 1)

    def forward(self, states: torch.Tensor) -> tuple[torch.Tensor, torch.Tensor]:
        hidden = torch.tanh(self.hidden(states))
        policy_logits = self.policy(hidden)
        value = torch.tanh(self.value(hidden)).squeeze(-1)
        return policy_logits, value

    @classmethod
    def from_dart_json(cls, payload: dict[str, Any]) -> "CardmateNet":
        sizes = ModelSizes(
            input_size=int(payload["inputSize"]),
            hidden_size=int(payload["hiddenSize"]),
            output_size=int(payload["outputSize"]),
        )
        model = cls(sizes)
        with torch.no_grad():
            model.hidden.weight.copy_(
                torch.tensor(payload["w1"], dtype=torch.float32)
            )
            model.hidden.bias.copy_(
                torch.tensor(payload["b1"], dtype=torch.float32)
            )
            model.policy.weight.copy_(
                torch.tensor(payload["policyW"], dtype=torch.float32)
            )
            model.policy.bias.copy_(
                torch.tensor(payload["policyB"], dtype=torch.float32)
            )
            model.value.weight.copy_(
                torch.tensor([payload["valueW"]], dtype=torch.float32)
            )
            model.value.bias.copy_(
                torch.tensor([payload["valueB"]], dtype=torch.float32)
            )
        return model

    def to_dart_json(self) -> dict[str, Any]:
        return {
            "inputSize": self.sizes.input_size,
            "hiddenSize": self.sizes.hidden_size,
            "outputSize": self.sizes.output_size,
            "w1": self.hidden.weight.detach().cpu().tolist(),
            "b1": self.hidden.bias.detach().cpu().tolist(),
            "policyW": self.policy.weight.detach().cpu().tolist(),
            "policyB": self.policy.bias.detach().cpu().tolist(),
            "valueW": self.value.weight.detach().cpu().squeeze(0).tolist(),
            "valueB": float(self.value.bias.detach().cpu().item()),
        }

