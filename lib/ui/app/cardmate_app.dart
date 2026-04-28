import 'package:flutter/material.dart';

import '../screens/game/game_page.dart';
import 'cardmate_theme.dart';

class CardmateApp extends StatelessWidget {
  const CardmateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cardmate',
      theme: buildCardmateTheme(),
      home: const GamePage(),
    );
  }
}
