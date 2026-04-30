import 'package:flutter/material.dart';

class CardShell extends StatelessWidget {
  final Widget child;

  const CardShell({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(14);
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF11191B), Color(0xFF2A1B15), Color(0xFF0D0B09)],
        ),
        borderRadius: radius,
        boxShadow: const [
          BoxShadow(
            color: Color(0x99000000),
            blurRadius: 18,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: DecoratedBox(
          position: DecorationPosition.foreground,
          decoration: BoxDecoration(
            borderRadius: radius,
            border: Border.all(color: const Color(0xFFD6A84B), width: 2),
          ),
          child: child,
        ),
      ),
    );
  }
}
