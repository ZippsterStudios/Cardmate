import 'package:flutter/material.dart';

import '../shared/fantasy_panel.dart';

class FantasyTopBar extends StatelessWidget {
  final String turnLabel;
  final int turnNumber;

  const FantasyTopBar({
    super.key,
    required this.turnLabel,
    required this.turnNumber,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 760) {
          return _CompactTopBar(turnNumber: turnNumber, turnLabel: turnLabel);
        }
        return Row(
          children: [
            const Expanded(
              child: _PlayerPlaque(
                name: 'ShadowKnight',
                subtitle: 'You',
                rating: '1420',
                portraitAsset: 'assets/images/ui/portrait_white.jpg',
              ),
            ),
            SizedBox(
              width: 220,
              child: _TurnPlaque(
                turnNumber: turnNumber,
                turnLabel: turnLabel,
              ),
            ),
            const Expanded(
              child: _PlayerPlaque(
                name: 'IronRegent',
                subtitle: 'Bot',
                rating: '1398',
                portraitAsset: 'assets/images/ui/portrait_black.jpg',
              ),
            ),
          ],
        );
      },
    );
  }
}

class _CompactTopBar extends StatelessWidget {
  final int turnNumber;
  final String turnLabel;

  const _CompactTopBar({required this.turnNumber, required this.turnLabel});

  @override
  Widget build(BuildContext context) {
    return FantasyPanel(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Cardmate', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 4),
          Text(
            'TURN $turnNumber | ${turnLabel == 'White' ? 'YOUR TURN' : 'BOT TURN'}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 6),
          Row(
            children: const [
              Expanded(
                  child: _CompactPlayer(name: 'ShadowKnight', role: 'You')),
              SizedBox(width: 10),
              Expanded(child: _CompactPlayer(name: 'IronRegent', role: 'Bot')),
            ],
          ),
        ],
      ),
    );
  }
}

class _CompactPlayer extends StatelessWidget {
  final String name;
  final String role;

  const _CompactPlayer({required this.name, required this.role});

  @override
  Widget build(BuildContext context) {
    return Text(
      '$role: $name',
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.labelLarge,
    );
  }
}

class _PlayerPlaque extends StatelessWidget {
  final String name;
  final String subtitle;
  final String rating;
  final String portraitAsset;

  const _PlayerPlaque({
    required this.name,
    required this.subtitle,
    required this.rating,
    required this.portraitAsset,
  });

  @override
  Widget build(BuildContext context) {
    return _GoldFrame(
      child: Row(
        children: [
          _Portrait(asset: portraitAsset),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Text(subtitle,
                    style: const TextStyle(color: Color(0xFFD6A84B))),
                Text('RATING $rating', style: const TextStyle(fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TurnPlaque extends StatelessWidget {
  final int turnNumber;
  final String turnLabel;

  const _TurnPlaque({required this.turnNumber, required this.turnLabel});

  @override
  Widget build(BuildContext context) {
    return _GoldFrame(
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

class _GoldFrame extends StatelessWidget {
  final Widget child;

  const _GoldFrame({required this.child});

  @override
  Widget build(BuildContext context) {
    return FantasyPanel(child: child);
  }
}
