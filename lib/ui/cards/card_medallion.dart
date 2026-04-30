import 'package:flutter/material.dart';

class CardMedallion extends StatelessWidget {
  final String symbol;
  final bool compact;

  const CardMedallion({
    super.key,
    required this.symbol,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final size = compact ? 38.0 : 44.0;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const RadialGradient(
          colors: [Color(0xFF6A2118), Color(0xFF170806)],
        ),
        border: Border.all(color: const Color(0xFFD6A84B), width: 2),
      ),
      child: Center(
        child: Text(symbol, style: TextStyle(fontSize: compact ? 18 : 21)),
      ),
    );
  }
}
