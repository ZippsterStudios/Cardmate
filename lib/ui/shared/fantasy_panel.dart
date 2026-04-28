import 'package:flutter/material.dart';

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
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: DecoratedBox(
        decoration: BoxDecoration(
          image: const DecorationImage(
            image: AssetImage('assets/images/ui/panel_surface.jpg'),
            fit: BoxFit.cover,
          ),
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(
            color: const Color(0xFFD6A84B),
            width: borderWidth,
          ),
          boxShadow: const [
            BoxShadow(color: Colors.black87, blurRadius: 16),
          ],
        ),
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}
