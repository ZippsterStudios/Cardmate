import 'package:flutter/material.dart';

import 'fantasy_action_button.dart';
import 'game_result_banner.dart';
import 'instruction_box.dart';
import 'move_log.dart';
import 'playback_controls.dart';

class CompactGameStatus extends StatelessWidget {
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

  const CompactGameStatus({
    super.key,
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
    final text = ruleDescription.isEmpty ? message : ruleDescription;
    final title = canAcknowledgeSkip
        ? 'Skipping Turn'
        : ruleDescription.isEmpty
            ? 'Status'
            : 'Card Rule';
    return LayoutBuilder(
      builder: (context, constraints) {
        final roomy = constraints.maxHeight >= 250;
        final playbackActive = playbackLabel != null;
        final cardWidth =
            (constraints.maxWidth * 0.36).clamp(118.0, 190.0).toDouble();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (winnerLabel != null) ...[
              GameResultBanner(label: winnerLabel!, compact: true),
              const SizedBox(height: 7),
            ],
            if (!playbackActive) _ruleRow(cardWidth, roomy, title, text),
            if (roomy && winnerLabel == null) ...[
              const SizedBox(height: 7),
              Expanded(flex: 4, child: MoveLog(moves: moveLog)),
            ],
            if (playbackLabel case final label?) ...[
              const SizedBox(height: 7),
              SizedBox(
                height: 42,
                child: PlaybackControls(
                  label: label,
                  canPrevious: canPlaybackPrevious,
                  canNext: canPlaybackNext,
                  onPrevious: onPlaybackPrevious,
                  onNext: onPlaybackNext,
                ),
              ),
            ],
            const SizedBox(height: 7),
            SizedBox(height: roomy ? 40 : 36, child: _actions()),
          ],
        );
      },
    );
  }

  Widget _ruleRow(double cardWidth, bool roomy, String title, String text) {
    return Expanded(
      flex: winnerLabel == null && roomy ? 5 : 1,
      child: Row(
        children: [
          SizedBox(width: cardWidth, child: card),
          const SizedBox(width: 7),
          Expanded(
            child: InstructionBox(
              title: title,
              text: text,
              botThinking: botThinking,
            ),
          ),
        ],
      ),
    );
  }

  Widget _actions() {
    return Row(
      children: [
        Expanded(
          child: FantasyActionButton(
            onPressed: canAcknowledgeSkip
                ? onAcknowledgeSkip
                : canDraw
                    ? onDraw
                    : null,
            icon: canAcknowledgeSkip ? Icons.check_rounded : Icons.flip,
            label: canAcknowledgeSkip ? 'OK' : 'Draw',
          ),
        ),
        const SizedBox(width: 7),
        Expanded(
          child: FantasyActionButton(
            onPressed: onNewGame,
            icon: Icons.refresh,
            label: isGameOver ? 'Again' : 'New Game',
          ),
        ),
        const SizedBox(width: 7),
        Expanded(
          child: FantasyActionButton(
            onPressed: onMainMenu,
            icon: Icons.home_rounded,
            label: 'Menu',
          ),
        ),
      ],
    );
  }
}
