import 'package:flutter/material.dart';

import '../styles/style_scope.dart';

class FantasyActionButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final IconData icon;
  final String label;

  const FantasyActionButton({
    super.key,
    required this.onPressed,
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final style = StyleScope.of(context);
    final buttonAsset = style.buttonAsset;
    final enabled = onPressed != null;
    return Opacity(
      opacity: enabled ? 1 : 0.45,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(8),
          child: Ink(
            height: 36,
            decoration: BoxDecoration(
              color: style.surface,
              image: buttonAsset == null
                  ? null
                  : DecorationImage(
                      image: AssetImage(buttonAsset),
                      fit: BoxFit.cover,
                    ),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: style.panelBorder),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 17, color: style.primary),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: style.text,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
