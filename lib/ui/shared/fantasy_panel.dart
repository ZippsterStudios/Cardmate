import 'package:flutter/material.dart';

import '../styles/style_scope.dart';

class FantasyPanel extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final double borderWidth;

  const FantasyPanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(10),
    this.radius = 12,
    this.borderWidth = 1.5,
  });

  @override
  Widget build(BuildContext context) {
    final style = StyleScope.of(context);
    final panelAsset = style.panelAsset;
    final borderRadius = BorderRadius.circular(radius);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: style.panel,
        image: panelAsset == null
            ? null
            : DecorationImage(
                image: AssetImage(panelAsset),
                fit: BoxFit.cover,
              ),
        borderRadius: borderRadius,
        border: Border.all(
          color: style.panelBorder,
          width: borderWidth,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.22),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: borderRadius,
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}
