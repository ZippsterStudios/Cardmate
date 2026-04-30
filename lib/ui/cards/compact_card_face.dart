import 'package:flutter/material.dart';

import '../../cards/card.dart' as game_card;
import 'card_medallion.dart';
import 'card_shell.dart';

class CompactCardFace extends StatelessWidget {
  final game_card.Card card;

  const CompactCardFace({super.key, required this.card});

  @override
  Widget build(BuildContext context) {
    return CardShell(
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(_mobileArtAsset(card.artAsset), fit: BoxFit.cover),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xE6080604), Color(0xAA17110D)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
            ),
          ),
          Positioned(
            left: 10,
            top: 10,
            child: CardMedallion(symbol: card.symbol, compact: true),
          ),
          Positioned(
            left: 54,
            right: 10,
            top: 0,
            bottom: 0,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                card.name,
                maxLines: 1,
                style: const TextStyle(
                  color: Color(0xFFF5EBD5),
                  fontWeight: FontWeight.w900,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _mobileArtAsset(String asset) {
    return asset.replaceFirst(
      'assets/images/cards/',
      'assets/images/cards/mobile/',
    );
  }
}
