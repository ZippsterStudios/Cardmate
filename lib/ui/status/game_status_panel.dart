import 'package:flutter/material.dart';

import 'compact_game_status.dart';
import 'status_frame.dart';
import 'wide_game_status.dart';

class GameStatusPanel extends StatelessWidget {
  final String turnLabel;
  final int turnNumber;
  final String? winnerLabel;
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
  final String? playbackLabel;
  final bool canPlaybackPrevious;
  final bool canPlaybackNext;
  final VoidCallback onPlaybackPrevious;
  final VoidCallback onPlaybackNext;
  final Widget card;

  const GameStatusPanel({
    super.key,
    required this.turnLabel,
    required this.turnNumber,
    required this.winnerLabel,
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
    required this.playbackLabel,
    required this.canPlaybackPrevious,
    required this.canPlaybackNext,
    required this.onPlaybackPrevious,
    required this.onPlaybackNext,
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
      winnerLabel: winnerLabel,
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
      playbackLabel: playbackLabel,
      canPlaybackPrevious: canPlaybackPrevious,
      canPlaybackNext: canPlaybackNext,
      onPlaybackPrevious: onPlaybackPrevious,
      onPlaybackNext: onPlaybackNext,
      card: card,
    );
  }

  Widget _wide() {
    return WideGameStatus(
      turnLabel: turnLabel,
      turnNumber: turnNumber,
      winnerLabel: winnerLabel,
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
      playbackLabel: playbackLabel,
      canPlaybackPrevious: canPlaybackPrevious,
      canPlaybackNext: canPlaybackNext,
      onPlaybackPrevious: onPlaybackPrevious,
      onPlaybackNext: onPlaybackNext,
      card: card,
    );
  }
}
