import 'package:flutter/material.dart';

import '../screens/menu/main_menu_page.dart';
import '../styles/style_catalog.dart';
import '../styles/style_scope.dart';
import 'cardmate_theme.dart';

class CardmateApp extends StatefulWidget {
  const CardmateApp({super.key});

  @override
  State<CardmateApp> createState() => _CardmateAppState();
}

class _CardmateAppState extends State<CardmateApp> {
  final _styleId = ValueNotifier(cardmateStyles.first.id);

  @override
  void dispose() {
    _styleId.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _styleId,
      builder: (context, id, _) {
        final style = styleFor(id);
        return StyleScope(
          controller: _styleId,
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Cardmate',
            theme: buildCardmateTheme(style),
            builder: _scaledText,
            home: const MainMenuPage(),
          ),
        );
      },
    );
  }

  Widget _scaledText(BuildContext context, Widget? child) {
    final media = MediaQuery.of(context);
    return MediaQuery(
      data: media.copyWith(
        textScaler: media.textScaler.clamp(
          minScaleFactor: 0.92,
          maxScaleFactor: 1.08,
        ),
      ),
      child: child ?? const SizedBox.shrink(),
    );
  }
}
