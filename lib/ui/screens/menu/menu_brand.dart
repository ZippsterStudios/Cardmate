import 'package:flutter/material.dart';

class MenuBrand extends StatelessWidget {
  final bool compact;

  const MenuBrand({super.key, this.compact = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
          compact ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Text(
          'Cardmate',
          textAlign: compact ? TextAlign.center : TextAlign.left,
          style: TextStyle(
            color: const Color(0xFFF7E8C6),
            fontSize: compact ? 50 : 72,
            height: 0.92,
            fontWeight: FontWeight.w900,
            letterSpacing: 0,
            shadows: const [
              Shadow(
                color: Color(0xFF000000),
                blurRadius: 16,
                offset: Offset(0, 4),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Draw the rule. Break the board.',
          textAlign: compact ? TextAlign.center : TextAlign.left,
          style: TextStyle(
            color: const Color(0xFFD6B05F),
            fontSize: compact ? 17 : 22,
            fontWeight: FontWeight.w800,
            letterSpacing: 0,
          ),
        ),
      ],
    );
  }
}
