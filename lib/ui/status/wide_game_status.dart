import 'package:flutter/material.dart';

import 'fantasy_action_button.dart';
import 'game_result_banner.dart';
import 'move_log.dart';
import 'playback_controls.dart';
import 'wide_status_widgets.dart';

class WideGameStatus extends StatelessWidget {
  final String turnLabel;
  final int turnNumber;
  final String? winnerLabel;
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
  final String? playbackLabel;
  final bool canPlaybackPrevious;
  final bool canPlaybackNext;
  final VoidCallback onPlaybackPrevious;
  final VoidCallback onPlaybackNext;
  final Widget card;

  const WideGameStatus({
    super.key,
    required this.turnLabel,
    required this.turnNumber,
    required this.winnerLabel,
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
    required this.playbackLabel,
    required this.canPlaybackPrevious,
    required this.canPlaybackNext,
    required this.onPlaybackPrevious,
    required this.onPlaybackNext,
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
        if (winnerLabel != null) ...[
          GameResultBanner(label: winnerLabel!),
          const SizedBox(height: 8),
        ],
        StatusMessage(
          message: message,
          detail: statusDetail,
          botThinking: botThinking,
        ),
        const SizedBox(height: 8),
        if (playbackLabel case final label?) ...[
          PlaybackControls(
            label: label,
            canPrevious: canPlaybackPrevious,
            canNext: canPlaybackNext,
            onPrevious: onPlaybackPrevious,
            onNext: onPlaybackNext,
          ),
          const SizedBox(height: 8),
        ],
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
