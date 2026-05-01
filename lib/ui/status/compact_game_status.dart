import 'package:flutter/material.dart';

import 'fantasy_action_button.dart';
import 'instruction_box.dart';
import 'move_log.dart';

class CompactGameStatus extends StatelessWidget {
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

  const CompactGameStatus({
    super.key,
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
    final text = ruleDescription.isEmpty ? message : ruleDescription;
    final title = canAcknowledgeSkip
        ? 'Skipping Turn'
        : ruleDescription.isEmpty
            ? 'Status'
            : 'Card Rule';
    return LayoutBuilder(
      builder: (context, constraints) {
        final roomy = constraints.maxHeight >= 250;
        final cardWidth =
            (constraints.maxWidth * 0.36).clamp(118.0, 190.0).toDouble();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              flex: roomy ? 5 : 1,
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
            ),
            if (roomy) ...[
              const SizedBox(height: 7),
              Expanded(flex: 4, child: MoveLog(moves: moveLog)),
            ],
            const SizedBox(height: 7),
            SizedBox(height: roomy ? 40 : 36, child: _actions()),
          ],
        );
      },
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
