import 'package:flutter/material.dart';

import '../../bot/bot_difficulty.dart';
import '../game/game_page.dart';
import 'card_deck_sheet.dart';
import 'menu_button.dart';

class MenuActions extends StatelessWidget {
  final bool compact;
  final BotDifficulty difficulty;

  const MenuActions({
    super.key,
    required this.compact,
    required this.difficulty,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MenuButton(
          label: 'Versus Computer',
          icon: Icons.play_arrow_rounded,
          primary: true,
          height: compact ? 56 : 62,
          onPressed: () => _startComputerGame(context),
        ),
        const SizedBox(height: 12),
        MenuButton(
          label: 'Two Player',
          icon: Icons.people_alt_rounded,
          height: compact ? 50 : 54,
          onPressed: () => _startTwoPlayerGame(context),
        ),
        const SizedBox(height: 12),
        MenuButton(
          label: 'Card Deck',
          icon: Icons.style_rounded,
          height: compact ? 50 : 54,
          onPressed: () => showCardDeck(context),
        ),
      ],
    );
  }

  void _startComputerGame(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => GamePage(
          mode: GameMode.versusComputer,
          botDifficulty: difficulty,
        ),
      ),
    );
  }

  void _startTwoPlayerGame(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const GamePage(mode: GameMode.twoPlayer),
      ),
    );
  }
}
