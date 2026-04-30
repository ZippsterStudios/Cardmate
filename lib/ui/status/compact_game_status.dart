import 'package:flutter/material.dart';

import 'fantasy_action_button.dart';
import 'instruction_box.dart';

class CompactGameStatus extends StatelessWidget {
  final String message;
  final String ruleDescription;
  final bool canDraw;
  final bool isGameOver;
  final bool botThinking;
  final VoidCallback onDraw;
  final VoidCallback onNewGame;
  final Widget card;

  const CompactGameStatus({
    super.key,
    required this.message,
    required this.ruleDescription,
    required this.canDraw,
    required this.isGameOver,
    required this.botThinking,
    required this.onDraw,
    required this.onNewGame,
    required this.card,
  });

  @override
  Widget build(BuildContext context) {
    final text = ruleDescription.isEmpty ? message : ruleDescription;
    final title = ruleDescription.isEmpty ? 'Status' : 'Card Rule';
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = (constraints.maxWidth * 0.27).clamp(84.0, 124.0);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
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
            const SizedBox(height: 6),
            SizedBox(height: 36, child: _actions()),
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
            onPressed: canDraw ? onDraw : null,
            icon: Icons.flip,
            label: 'Draw',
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
      ],
    );
  }
}
