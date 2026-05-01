import 'package:flutter/material.dart';

import '../../bot/bot_difficulty.dart';
import 'appearance_selector.dart';
import 'difficulty_selector.dart';
import 'menu_actions.dart';
import 'menu_brand.dart';
import 'menu_showcase.dart';

class MenuLayout extends StatelessWidget {
  final BotDifficulty difficulty;
  final ValueChanged<BotDifficulty> onDifficultyChanged;

  const MenuLayout({
    super.key,
    required this.difficulty,
    required this.onDifficultyChanged,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 720;
        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                compact ? 20 : 42,
                compact ? 18 : 34,
                compact ? 20 : 42,
                compact ? 20 : 34,
              ),
              child: compact
                  ? _CompactMenu(
                      height: constraints.maxHeight,
                      difficulty: difficulty,
                      onDifficultyChanged: onDifficultyChanged,
                    )
                  : _WideMenu(
                      height: constraints.maxHeight,
                      difficulty: difficulty,
                      onDifficultyChanged: onDifficultyChanged,
                    ),
            ),
          ),
        );
      },
    );
  }
}

class _CompactMenu extends StatelessWidget {
  final double height;
  final BotDifficulty difficulty;
  final ValueChanged<BotDifficulty> onDifficultyChanged;

  const _CompactMenu({
    required this.height,
    required this.difficulty,
    required this.onDifficultyChanged,
  });

  @override
  Widget build(BuildContext context) {
    final showcaseHeight = (height * 0.36).clamp(210.0, 320.0).toDouble();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const MenuBrand(compact: true),
        const SizedBox(height: 18),
        SizedBox(height: showcaseHeight, child: const MenuShowcase()),
        const SizedBox(height: 22),
        const AppearanceSelector(),
        const SizedBox(height: 12),
        DifficultySelector(value: difficulty, onChanged: onDifficultyChanged),
        const SizedBox(height: 12),
        MenuActions(compact: true, difficulty: difficulty),
      ],
    );
  }
}

class _WideMenu extends StatelessWidget {
  final double height;
  final BotDifficulty difficulty;
  final ValueChanged<BotDifficulty> onDifficultyChanged;

  const _WideMenu({
    required this.height,
    required this.difficulty,
    required this.onDifficultyChanged,
  });

  @override
  Widget build(BuildContext context) {
    final showcaseHeight = (height * 0.58).clamp(360.0, 560.0).toDouble();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Expanded(child: MenuBrand()),
            const SizedBox(width: 34),
            SizedBox(
              width: 330,
              child: Column(
                children: [
                  const AppearanceSelector(),
                  const SizedBox(height: 12),
                  DifficultySelector(
                    value: difficulty,
                    onChanged: onDifficultyChanged,
                  ),
                  const SizedBox(height: 12),
                  MenuActions(compact: false, difficulty: difficulty),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 28),
        SizedBox(height: showcaseHeight, child: const MenuShowcase()),
      ],
    );
  }
}
