import 'package:flutter/material.dart';

import '../../bot/bot_difficulty.dart';
import '../../styles/style_scope.dart';
import 'menu_layout.dart';

class MainMenuPage extends StatefulWidget {
  const MainMenuPage({super.key});

  @override
  State<MainMenuPage> createState() => _MainMenuPageState();
}

class _MainMenuPageState extends State<MainMenuPage> {
  BotDifficulty _difficulty = BotDifficulty.medium;

  @override
  Widget build(BuildContext context) {
    final style = StyleScope.of(context);
    return Scaffold(
      body: SafeArea(
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (style.backgroundAsset case final asset?)
              Image.asset(asset, fit: BoxFit.cover)
            else
              ColoredBox(color: style.background),
            ColoredBox(color: style.overlay),
            MenuLayout(
              difficulty: _difficulty,
              onDifficultyChanged: _setDifficulty,
            ),
          ],
        ),
      ),
    );
  }

  void _setDifficulty(BotDifficulty difficulty) {
    setState(() {
      _difficulty = difficulty;
    });
  }
}
