import 'package:flutter/material.dart';

import '../cardmate_style.dart';

const fantasyStyle = CardmateStyle(
  id: UiStyleId.fantasy,
  label: 'Gritty',
  description: 'Dark fantasy board',
  brightness: Brightness.dark,
  background: Color(0xFF171916),
  surface: Color(0xFF23251F),
  panel: Color(0x6612110D),
  panelBorder: Color(0xFFD6A84B),
  primary: Color(0xFFD6B05F),
  accent: Color(0xFF72A98F),
  text: Color(0xFFF5EBD5),
  mutedText: Color(0xBFF5EBD5),
  boardLight: Color(0xFFE2C78A),
  boardDark: Color(0xFF161714),
  selected: Color(0x55D6A84B),
  legalMove: Color(0x88D6B05F),
  overlay: Color(0x66000000),
  backgroundAsset: 'assets/images/ui/screen_background.jpg',
  panelAsset: 'assets/images/ui/panel_surface.jpg',
  buttonAsset: 'assets/images/ui/button_surface.jpg',
  boardTrayAsset: 'assets/images/ui/board_tray.jpg',
  lightSquareAsset: 'assets/images/board/light_square.jpg',
  darkSquareAsset: 'assets/images/board/dark_square.jpg',
);
