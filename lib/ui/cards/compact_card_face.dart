import 'package:flutter/material.dart';

import '../../cards/card.dart' as game_card;
import 'card_medallion.dart';
import 'card_shell.dart';

class CompactCardFace extends StatelessWidget {
  final game_card.Card card;

  const CompactCardFace({super.key, required this.card});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final tiny = constraints.maxWidth < 128 || constraints.maxHeight < 72;
        return CardShell(
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(_mobileArtAsset(card.artAsset), fit: BoxFit.cover),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xF0080604),
                      Color(0xD6130E0A),
                      Color(0x77130E0A),
                    ],
                    stops: [0, 0.58, 1],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                ),
              ),
              Positioned(
                left: tiny ? 7 : 10,
                top: tiny ? 7 : 10,
                child: CardMedallion(symbol: card.symbol, compact: true),
              ),
              Positioned(
                left: tiny ? 48 : 58,
                right: 9,
                top: 8,
                bottom: 8,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    card.name,
                    maxLines: tiny ? 2 : 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: const Color(0xFFF7E9CA),
                      fontWeight: FontWeight.w900,
                      fontSize: tiny ? 12 : 14,
                      height: 0.98,
                      shadows: const [
                        Shadow(
                          color: Color(0xDD000000),
                          blurRadius: 4,
                          offset: Offset(0, 1),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String _mobileArtAsset(String asset) {
    return asset.replaceFirst(
      'assets/images/cards/',
      'assets/images/cards/mobile/',
    );
  }
}
