import 'package:flutter/material.dart';

import 'compact_game_status.dart';
import 'status_frame.dart';
import 'wide_game_status.dart';

class GameStatusPanel extends StatelessWidget {
  final String turnLabel;
  final int turnNumber;
  final String message;
  final String ruleDescription;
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

  const GameStatusPanel({
    super.key,
    required this.turnLabel,
    required this.turnNumber,
    required this.message,
    required this.ruleDescription,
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
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact =
            constraints.maxWidth < 760 || constraints.maxHeight < 300;
        return StatusFrame(
          compact: compact,
          child: compact ? _compact() : _wide(),
        );
      },
    );
  }

  Widget _compact() {
    return CompactGameStatus(
      message: message,
      ruleDescription: ruleDescription,
      canDraw: canDraw,
      canAcknowledgeSkip: canAcknowledgeSkip,
      isGameOver: isGameOver,
      botThinking: botThinking,
      moveLog: moveLog,
      onDraw: onDraw,
      onAcknowledgeSkip: onAcknowledgeSkip,
      onNewGame: onNewGame,
      onMainMenu: onMainMenu,
      card: card,
    );
  }

  Widget _wide() {
    return WideGameStatus(
      turnLabel: turnLabel,
      turnNumber: turnNumber,
      message: message,
      statusDetail: canAcknowledgeSkip ? ruleDescription : '',
      canDraw: canDraw,
      canAcknowledgeSkip: canAcknowledgeSkip,
      isGameOver: isGameOver,
      botThinking: botThinking,
      moveLog: moveLog,
      onDraw: onDraw,
      onAcknowledgeSkip: onAcknowledgeSkip,
      onNewGame: onNewGame,
      onMainMenu: onMainMenu,
      card: card,
    );
  }
}
