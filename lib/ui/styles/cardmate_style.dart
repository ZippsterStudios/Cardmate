import 'package:flutter/material.dart';

enum UiStyleId { fantasy, clean }

class CardmateStyle {
  final UiStyleId id;
  final String label;
  final String description;
  final Brightness brightness;
  final Color background;
  final Color surface;
  final Color panel;
  final Color panelBorder;
  final Color primary;
  final Color accent;
  final Color text;
  final Color mutedText;
  final Color boardLight;
  final Color boardDark;
  final Color selected;
  final Color legalMove;
  final Color overlay;
  final String? backgroundAsset;
  final String? panelAsset;
  final String? buttonAsset;
  final String? boardTrayAsset;
  final String? lightSquareAsset;
  final String? darkSquareAsset;

  const CardmateStyle({
    required this.id,
    required this.label,
    required this.description,
    required this.brightness,
    required this.background,
    required this.surface,
    required this.panel,
    required this.panelBorder,
    required this.primary,
    required this.accent,
    required this.text,
    required this.mutedText,
    required this.boardLight,
    required this.boardDark,
    required this.selected,
    required this.legalMove,
    required this.overlay,
    this.backgroundAsset,
    this.panelAsset,
    this.buttonAsset,
    this.boardTrayAsset,
    this.lightSquareAsset,
    this.darkSquareAsset,
  });

  bool get usesTextures => backgroundAsset != null;
}
