import 'dart:math';

import 'card.dart';

class CardDrawWeight {
  final Card card;
  final double weight;

  const CardDrawWeight({required this.card, required this.weight});
}

class CardDrawConfig {
  final List<CardDrawWeight> weights;

  CardDrawConfig(this.weights) {
    if (weights.isEmpty) {
      throw ArgumentError('Card draw config must contain at least one card.');
    }
    if (weights.any((entry) => entry.weight < 0)) {
      throw ArgumentError('Card draw weights cannot be negative.');
    }
    if (weights.every((entry) => entry.weight == 0)) {
      throw ArgumentError(
          'At least one card draw weight must be greater than zero.');
    }
  }

  factory CardDrawConfig.uniform(List<Card> cards) {
    return CardDrawConfig([
      for (final card in cards) CardDrawWeight(card: card, weight: 1),
    ]);
  }

  Card draw(Random random) {
    final total = weights.fold<double>(0, (sum, entry) => sum + entry.weight);
    var roll = random.nextDouble() * total;

    for (final entry in weights) {
      if (entry.weight == 0) continue;
      roll -= entry.weight;
      if (roll <= 0) return entry.card;
    }

    return weights.lastWhere((entry) => entry.weight > 0).card;
  }
}
