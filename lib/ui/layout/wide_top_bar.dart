import 'package:flutter/material.dart';

import 'player_plaque.dart';

class WideTopBar extends StatelessWidget {
  final int turnNumber;
  final String turnLabel;

  const WideTopBar({
    super.key,
    required this.turnNumber,
    required this.turnLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: PlayerPlaque(
            name: 'ShadowKnight',
            subtitle: 'You',
            rating: '1420',
            portraitAsset: 'assets/images/ui/portrait_white.jpg',
          ),
        ),
        SizedBox(
          width: 220,
          child: TurnPlaque(turnNumber: turnNumber, turnLabel: turnLabel),
        ),
        const Expanded(
          child: PlayerPlaque(
            name: 'IronRegent',
            subtitle: 'Bot',
            rating: '1398',
            portraitAsset: 'assets/images/ui/portrait_black.jpg',
          ),
        ),
      ],
    );
  }
}
