import 'package:flutter/material.dart';

import 'fantasy_action_button.dart';
import 'move_log.dart';
import 'wide_status_widgets.dart';

class WideGameStatus extends StatelessWidget {
  final String turnLabel;
  final int turnNumber;
  final String message;
  final bool canDraw;
  final bool isGameOver;
  final bool botThinking;
  final List<String> moveLog;
  final VoidCallback onDraw;
  final VoidCallback onNewGame;
  final Widget card;

  const WideGameStatus({
    super.key,
    required this.turnLabel,
    required this.turnNumber,
    required this.message,
    required this.canDraw,
    required this.isGameOver,
    required this.botThinking,
    required this.moveLog,
    required this.onDraw,
    required this.onNewGame,
    required this.card,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(flex: 5, child: card),
        const SizedBox(width: 14),
        SizedBox(width: 220, child: _sidePanel()),
      ],
    );
  }

  Widget _sidePanel() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TurnBadge(turnNumber: turnNumber, turnLabel: turnLabel),
        const SizedBox(height: 8),
        StatusMessage(message: message, botThinking: botThinking),
        const SizedBox(height: 8),
        FantasyActionButton(
          onPressed: canDraw ? onDraw : null,
          icon: Icons.flip,
          label: 'Draw Card',
        ),
        const SizedBox(height: 6),
        FantasyActionButton(
          onPressed: onNewGame,
          icon: Icons.refresh,
          label: isGameOver ? 'Play Again' : 'New Game',
        ),
        const SizedBox(height: 6),
        Expanded(child: MoveLog(moves: moveLog)),
      ],
    );
  }
}
