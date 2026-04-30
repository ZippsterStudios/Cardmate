import 'package:flutter/material.dart';

import '../../cards/card.dart' as game_card;
import 'card_copy.dart';
import 'card_illustration.dart';
import 'card_shell.dart';
import 'compact_card_face.dart';

class CardFace extends StatelessWidget {
  final game_card.Card card;

  const CardFace({super.key, required this.card});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 270 || constraints.maxHeight < 120) {
          return CompactCardFace(card: card);
        }
        return CardShell(
          child: Row(
            children: [
              Expanded(flex: 4, child: CardIllustration(card: card)),
              Expanded(flex: 6, child: CardCopy(card: card)),
            ],
          ),
        );
      },
    );
  }
}
