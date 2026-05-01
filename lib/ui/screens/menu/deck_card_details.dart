import 'package:flutter/material.dart';

import '../../../cards/card.dart' as game_card;

class CardArt extends StatelessWidget {
  final game_card.Card card;

  const CardArt({super.key, required this.card});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.asset(
        card.artAsset.replaceFirst(
          'assets/images/cards/',
          'assets/images/cards/mobile/',
        ),
        width: 94,
        height: 120,
        fit: BoxFit.cover,
      ),
    );
  }
}

class DeckCardCopy extends StatelessWidget {
  final game_card.Card card;
  final String drawProbabilityLabel;

  const DeckCardCopy({
    super.key,
    required this.card,
    required this.drawProbabilityLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          card.name,
          style: const TextStyle(
            color: Color(0xFFF7E8C6),
            fontSize: 21,
            height: 1.04,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 7),
        _DrawChance(label: drawProbabilityLabel),
        const SizedBox(height: 8),
        Text(
          card.ruleText.replaceAll('\n', ' '),
          style: const TextStyle(
            color: Color(0xDDF5EBD5),
            fontSize: 15,
            height: 1.22,
            fontWeight: FontWeight.w700,
          ),
        ),
        if (card.flavorText.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(
            card.flavorText.replaceAll('\n', ' '),
            style: const TextStyle(
              color: Color(0xBFD6B05F),
              fontSize: 11,
              height: 1.18,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ],
    );
  }
}

class _DrawChance extends StatelessWidget {
  final String label;

  const _DrawChance({required this.label});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0x332B1604),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: const Color(0x80D6A84B)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.casino_rounded,
              size: 14,
              color: Color(0xFFD6B05F),
            ),
            const SizedBox(width: 5),
            Text(
              label,
              style: const TextStyle(
                color: Color(0xFFEFD394),
                fontSize: 12,
                height: 1,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
