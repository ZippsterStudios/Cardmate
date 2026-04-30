import 'package:flutter/material.dart';

import '../../cards/card.dart' as game_card;
import 'card_medallion.dart';

class CardIllustration extends StatelessWidget {
  final game_card.Card card;

  const CardIllustration({super.key, required this.card});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(card.artAsset, fit: BoxFit.cover),
        const DecoratedBox(
          decoration: BoxDecoration(
            border: Border(right: BorderSide(color: Color(0xFFD6A84B))),
          ),
        ),
        Positioned(
          left: 10,
          top: 10,
          child: CardMedallion(symbol: card.symbol),
        ),
      ],
    );
  }
}
