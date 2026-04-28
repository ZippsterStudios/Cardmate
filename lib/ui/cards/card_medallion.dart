import 'package:flutter/material.dart';

class CardMedallion extends StatelessWidget {
  final String symbol;

  const CardMedallion({super.key, required this.symbol});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const RadialGradient(
          colors: [Color(0xFF6A2118), Color(0xFF170806)],
        ),
        border: Border.all(color: const Color(0xFFD6A84B), width: 2),
      ),
      child: Center(child: Text(symbol, style: const TextStyle(fontSize: 21))),
    );
  }
}
