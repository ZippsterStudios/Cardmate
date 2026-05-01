import 'package:flutter/material.dart';

import '../../bot/bot_difficulty.dart';
import '../../styles/style_scope.dart';

class DifficultySelector extends StatelessWidget {
  final BotDifficulty value;
  final ValueChanged<BotDifficulty> onChanged;

  const DifficultySelector({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final style = StyleScope.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: style.panel,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: style.panelBorder.withValues(alpha: 0.7)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'AI Difficulty',
              style: TextStyle(
                color: style.primary,
                fontSize: 13,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 7),
            SegmentedButton<BotDifficulty>(
              segments: [
                for (final difficulty in BotDifficulty.values)
                  ButtonSegment(
                    value: difficulty,
                    label: Text(difficulty.label),
                  ),
              ],
              selected: {value},
              onSelectionChanged: (selection) => onChanged(selection.single),
              showSelectedIcon: false,
            ),
            const SizedBox(height: 6),
            Text(
              value.description,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: style.mutedText,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
