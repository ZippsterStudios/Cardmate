import 'package:flutter/material.dart';

import '../shared/fantasy_panel.dart';
import 'fantasy_action_button.dart';
import 'move_log.dart';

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
        return _RuleFrame(
          compact: compact,
          child: compact ? _compact(constraints) : _wide(),
        );
      },
    );
  }

  Widget _wide() {
    return Row(
      children: [
        Expanded(flex: 5, child: card),
        const SizedBox(width: 14),
        SizedBox(
          width: 220,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _TurnBadge(turnNumber: turnNumber, turnLabel: turnLabel),
              const SizedBox(height: 8),
              _StatusMessage(message: message, botThinking: botThinking),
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
          ),
        ),
      ],
    );
  }

  Widget _compact(BoxConstraints constraints) {
    final cardWidth =
        (constraints.maxWidth * 0.3).clamp(128.0, 180.0).toDouble();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: Row(
            children: [
              SizedBox(width: cardWidth, child: card),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: _InstructionBox(
                        title: ruleDescription.isEmpty ? 'Status' : 'Card Rule',
                        text:
                            ruleDescription.isEmpty ? message : ruleDescription,
                        botThinking: botThinking,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: FantasyActionButton(
                onPressed: canDraw ? onDraw : null,
                icon: Icons.flip,
                label: 'Draw',
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: FantasyActionButton(
                onPressed: onNewGame,
                icon: Icons.refresh,
                label: isGameOver ? 'Again' : 'New Game',
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _RuleFrame extends StatelessWidget {
  final Widget child;
  final bool compact;

  const _RuleFrame({required this.child, this.compact = false});

  @override
  Widget build(BuildContext context) {
    return FantasyPanel(
      padding: EdgeInsets.all(compact ? 8 : 14),
      borderWidth: compact ? 1.5 : 2,
      child: child,
    );
  }
}

class _InstructionBox extends StatelessWidget {
  final String title;
  final String text;
  final bool botThinking;

  const _InstructionBox({
    required this.title,
    required this.text,
    required this.botThinking,
  });

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0x4423231B),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0x88D6A84B)),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 7, 10, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                if (botThinking) ...[
                  const SizedBox.square(
                    dimension: 13,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                  const SizedBox(width: 6),
                ],
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFFD6B05F),
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 3),
            Text(
              text,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Color(0xFFF5EBD5),
                fontSize: 15,
                height: 1.08,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusMessage extends StatelessWidget {
  final String message;
  final bool botThinking;

  const _StatusMessage({required this.message, required this.botThinking});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0x3323231B),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0x55D6A84B)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Row(
          children: [
            if (botThinking) ...[
              const SizedBox.square(
                dimension: 14,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
              const SizedBox(width: 8),
            ],
            Expanded(
              child: Text(
                message,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TurnBadge extends StatelessWidget {
  final int turnNumber;
  final String turnLabel;

  const _TurnBadge({required this.turnNumber, required this.turnLabel});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0x3323231B),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0x55D6A84B)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Text('Turn $turnNumber  |  $turnLabel',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium),
      ),
    );
  }
}
