import 'package:flutter/material.dart';

import '../shared/fantasy_panel.dart';
import '../styles/style_scope.dart';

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
    final style = StyleScope.of(context);
    final active = turnLabel == 'White' ? 'Your Turn' : 'Bot Turn';
    return Container(
      constraints: const BoxConstraints(maxWidth: 190),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: style.surface.withValues(alpha: 0.86),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: style.panelBorder.withValues(alpha: 0.65)),
      ),
      child: Text(
        'Turn $turnNumber  |  $active',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: style.text,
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
    final style = StyleScope.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: style.panel,
        borderRadius: BorderRadius.circular(7),
        border: Border.all(color: style.panelBorder.withValues(alpha: 0.4)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        child: Row(
          children: [
            Text(
              role,
              style: TextStyle(
                color: style.primary,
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
                style: TextStyle(
                  color: style.text,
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
