import 'package:flutter/material.dart';

import '../../styles/style_scope.dart';

class MenuShowcase extends StatelessWidget {
  const MenuShowcase({super.key});

  @override
  Widget build(BuildContext context) {
    final style = StyleScope.of(context);
    final trayAsset = style.boardTrayAsset;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: style.surface,
        image: trayAsset == null
            ? null
            : DecorationImage(
                image: AssetImage(trayAsset),
                fit: BoxFit.cover,
                colorFilter: const ColorFilter.mode(
                  Color(0x66000000),
                  BlendMode.darken,
                ),
              ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: style.panelBorder, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.22),
            blurRadius: 26,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          fit: StackFit.expand,
          children: const [
            _ShowcasePiece(
              asset: 'assets/images/pieces/white_king.png',
              alignment: Alignment(-0.72, 0.45),
              sizeFactor: 0.46,
              opacity: 0.82,
            ),
            _ShowcasePiece(
              asset: 'assets/images/pieces/black_knight.png',
              alignment: Alignment(0.68, -0.26),
              sizeFactor: 0.36,
              opacity: 0.72,
            ),
            _ShowcaseDeck(),
          ],
        ),
      ),
    );
  }
}

class _ShowcasePiece extends StatelessWidget {
  final String asset;
  final Alignment alignment;
  final double sizeFactor;
  final double opacity;

  const _ShowcasePiece({
    required this.asset,
    required this.alignment,
    required this.sizeFactor,
    required this.opacity,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: FractionallySizedBox(
        widthFactor: sizeFactor,
        heightFactor: sizeFactor,
        child: Opacity(
          opacity: opacity,
          child: Image.asset(asset, fit: BoxFit.contain),
        ),
      ),
    );
  }
}

class _ShowcaseDeck extends StatelessWidget {
  const _ShowcaseDeck();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: const Alignment(0.2, 0.08),
      child: FractionallySizedBox(
        widthFactor: 0.54,
        heightFactor: 0.78,
        child: Image.asset(
          'assets/images/ui/deck_stack.png',
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
