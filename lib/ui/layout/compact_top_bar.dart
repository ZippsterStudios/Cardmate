import 'package:flutter/material.dart';

import '../shared/fantasy_panel.dart';

class CompactTopBar extends StatelessWidget {
  final int turnNumber;
  final String turnLabel;

  const CompactTopBar({
    super.key,
    required this.turnNumber,
    required this.turnLabel,
  });

  @override
  Widget build(BuildContext context) {
    return FantasyPanel(
      radius: 8,
      padding: const EdgeInsets.fromLTRB(10, 7, 10, 7),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Flexible(
                child: Text(
                  'Cardmate',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontSize: 16,
                        height: 1,
                      ),
                ),
              ),
              const SizedBox(width: 8),
              _TurnChip(turnNumber: turnNumber, turnLabel: turnLabel),
            ],
          ),
          const SizedBox(height: 6),
          const Expanded(
            child: Row(
              children: [
                Expanded(
                    child: _CompactPlayer(name: 'ShadowKnight', role: 'You')),
                SizedBox(width: 8),
                Expanded(
                    child: _CompactPlayer(name: 'IronRegent', role: 'Bot')),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TurnChip extends StatelessWidget {
  final int turnNumber;
  final String turnLabel;

  const _TurnChip({required this.turnNumber, required this.turnLabel});

  @override
  Widget build(BuildContext context) {
    final active = turnLabel == 'White' ? 'Your Turn' : 'Bot Turn';
    return Container(
      constraints: const BoxConstraints(maxWidth: 190),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xAA090B09),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: const Color(0x99D6A84B)),
      ),
      child: Text(
        'Turn $turnNumber  |  $active',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          color: Color(0xFFF5EBD5),
          fontSize: 12,
          height: 1,
          fontWeight: FontWeight.w900,
        ),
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
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0x55181612),
        borderRadius: BorderRadius.circular(7),
        border: Border.all(color: const Color(0x44D6A84B)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        child: Row(
          children: [
            Text(
              role,
              style: const TextStyle(
                color: Color(0xFFD6B05F),
                fontSize: 11,
                fontWeight: FontWeight.w900,
                height: 1,
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.right,
                style: const TextStyle(
                  color: Color(0xFFF5EBD5),
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  height: 1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
