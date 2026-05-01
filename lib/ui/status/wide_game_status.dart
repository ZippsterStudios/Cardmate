import 'package:flutter/material.dart';

import 'fantasy_action_button.dart';
import 'move_log.dart';
import 'wide_status_widgets.dart';

class WideGameStatus extends StatelessWidget {
  final String turnLabel;
  final int turnNumber;
  final String message;
  final String statusDetail;
  final bool canDraw;
  final bool canAcknowledgeSkip;
  final bool isGameOver;
  final bool botThinking;
  final List<String> moveLog;
  final VoidCallback onDraw;
  final VoidCallback onAcknowledgeSkip;
  final VoidCallback onNewGame;
  final VoidCallback onMainMenu;
  final Widget card;

  const WideGameStatus({
    super.key,
    required this.turnLabel,
    required this.turnNumber,
    required this.message,
    required this.statusDetail,
    required this.canDraw,
    required this.canAcknowledgeSkip,
    required this.isGameOver,
    required this.botThinking,
    required this.moveLog,
    required this.onDraw,
    required this.onAcknowledgeSkip,
    required this.onNewGame,
    required this.onMainMenu,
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
        StatusMessage(
          message: message,
          detail: statusDetail,
          botThinking: botThinking,
        ),
        const SizedBox(height: 8),
        FantasyActionButton(
          onPressed: canAcknowledgeSkip
              ? onAcknowledgeSkip
              : canDraw
                  ? onDraw
                  : null,
          icon: canAcknowledgeSkip ? Icons.check_rounded : Icons.flip,
          label: canAcknowledgeSkip ? 'OK' : 'Draw Card',
        ),
        const SizedBox(height: 6),
        FantasyActionButton(
          onPressed: onNewGame,
          icon: Icons.refresh,
          label: isGameOver ? 'Play Again' : 'New Game',
        ),
        const SizedBox(height: 6),
        FantasyActionButton(
          onPressed: onMainMenu,
          icon: Icons.home_rounded,
          label: 'Main Menu',
        ),
        const SizedBox(height: 6),
        Expanded(child: MoveLog(moves: moveLog)),
      ],
    );
  }
}
