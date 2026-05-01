import 'package:flutter/material.dart';

import '../../styles/cardmate_style.dart';
import '../../styles/style_catalog.dart';
import '../../styles/style_scope.dart';

class AppearanceSelector extends StatelessWidget {
  const AppearanceSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final id = StyleScope.idOf(context);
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
              'Appearance',
              style: TextStyle(
                color: style.primary,
                fontSize: 13,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 7),
            SegmentedButton<UiStyleId>(
              segments: [
                for (final option in cardmateStyles)
                  ButtonSegment(value: option.id, label: Text(option.label)),
              ],
              selected: {id},
              onSelectionChanged: (selection) {
                StyleScope.setStyle(context, selection.single);
              },
              showSelectedIcon: false,
            ),
            const SizedBox(height: 6),
            Text(
              style.description,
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
