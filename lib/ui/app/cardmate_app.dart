import 'package:flutter/material.dart';

import '../screens/menu/main_menu_page.dart';
import 'cardmate_theme.dart';

class CardmateApp extends StatelessWidget {
  const CardmateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cardmate',
      theme: buildCardmateTheme(),
      builder: (context, child) {
        final media = MediaQuery.of(context);
        return MediaQuery(
          data: media.copyWith(
            textScaleFactor:
                media.textScaleFactor.clamp(0.92, 1.08).toDouble(),
          ),
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: const MainMenuPage(),
    );
  }
}
