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
  final bool isGameOver;
  final bool botThinking;
  final List<String> moveLog;
  final VoidCallback onDraw;
  final VoidCallback onNewGame;
  final Widget card;

  const GameStatusPanel({
    super.key,
    required this.turnLabel,
    required this.turnNumber,
    required this.message,
    required this.ruleDescription,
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
      isGameOver: isGameOver,
      botThinking: botThinking,
      moveLog: moveLog,
      onDraw: onDraw,
      onNewGame: onNewGame,
      card: card,
    );
  }

  Widget _wide() {
    return WideGameStatus(
      turnLabel: turnLabel,
      turnNumber: turnNumber,
      message: message,
      canDraw: canDraw,
      isGameOver: isGameOver,
      botThinking: botThinking,
      moveLog: moveLog,
      onDraw: onDraw,
      onNewGame: onNewGame,
      card: card,
    );
  }
}
