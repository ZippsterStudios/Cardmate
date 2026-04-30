import 'package:flutter/material.dart';

import '../shared/fantasy_panel.dart';

class PlayerPlaque extends StatelessWidget {
  final String name;
  final String subtitle;
  final String rating;
  final String portraitAsset;

  const PlayerPlaque({
    super.key,
    required this.name,
    required this.subtitle,
    required this.rating,
    required this.portraitAsset,
  });

  @override
  Widget build(BuildContext context) {
    return FantasyPanel(
      child: Row(
        children: [
          _Portrait(asset: portraitAsset),
          const SizedBox(width: 14),
          Expanded(
              child:
                  _PlayerCopy(name: name, subtitle: subtitle, rating: rating)),
        ],
      ),
    );
  }
}

class TurnPlaque extends StatelessWidget {
  final int turnNumber;
  final String turnLabel;

  const TurnPlaque({
    super.key,
    required this.turnNumber,
    required this.turnLabel,
  });

  @override
  Widget build(BuildContext context) {
    return FantasyPanel(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('Cardmate', style: TextStyle(color: Color(0xFFD6A84B))),
          const SizedBox(height: 2),
          Text('TURN $turnNumber',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 4),
          Text(
            turnLabel == 'White' ? 'YOUR TURN' : 'BOT TURN',
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ],
      ),
    );
  }
}

class _PlayerCopy extends StatelessWidget {
  final String name;
  final String subtitle;
  final String rating;

  const _PlayerCopy({
    required this.name,
    required this.subtitle,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        Text(subtitle, style: const TextStyle(color: Color(0xFFD6A84B))),
        Text('RATING $rating', style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

class _Portrait extends StatelessWidget {
  final String asset;

  const _Portrait({required this.asset});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 66,
      height: 66,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: const Color(0xFF11110E),
        border: Border.all(color: const Color(0xFFD6A84B), width: 2),
        image: DecorationImage(image: AssetImage(asset), fit: BoxFit.cover),
      ),
    );
  }
}
