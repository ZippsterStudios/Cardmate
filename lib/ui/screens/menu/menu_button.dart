import 'package:flutter/material.dart';

import '../../styles/style_scope.dart';

class MenuButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool primary;
  final double height;
  final VoidCallback onPressed;

  const MenuButton({
    super.key,
    required this.label,
    required this.icon,
    required this.height,
    required this.onPressed,
    this.primary = false,
  });

  @override
  Widget build(BuildContext context) {
    final style = StyleScope.of(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(10),
        child: Ink(
          height: height,
          decoration: _decoration(style),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: style.primary, size: primary ? 30 : 24),
              const SizedBox(width: 10),
              Flexible(
                child: _ButtonLabel(label: label, primary: primary),
              ),
            ],
          ),
        ),
      ),
    );
  }

  BoxDecoration _decoration(dynamic style) {
    return BoxDecoration(
      color: style.surface,
      image: style.buttonAsset == null
          ? null
          : DecorationImage(
              image: AssetImage(style.buttonAsset),
              fit: BoxFit.cover,
            ),
      borderRadius: BorderRadius.circular(10),
      border: Border.all(
        color: primary ? style.primary : style.panelBorder,
        width: primary ? 2 : 1.5,
      ),
      boxShadow: [
        if (primary)
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.18),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
      ],
    );
  }
}

class _ButtonLabel extends StatelessWidget {
  final String label;
  final bool primary;

  const _ButtonLabel({required this.label, required this.primary});

  @override
  Widget build(BuildContext context) {
    final style = StyleScope.of(context);
    return Text(
      label,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        color: style.text,
        fontSize: primary ? 22 : 18,
        fontWeight: FontWeight.w900,
        letterSpacing: 0,
      ),
    );
  }
}
