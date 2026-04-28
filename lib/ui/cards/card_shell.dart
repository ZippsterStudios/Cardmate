import 'package:flutter/material.dart';

class CardShell extends StatelessWidget {
  final Widget child;

  const CardShell({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF11191B), Color(0xFF2A1B15), Color(0xFF0D0B09)],
          ),
          border: Border.all(color: const Color(0xFFD6A84B), width: 2),
          boxShadow: const [
            BoxShadow(
              color: Colors.black54,
              blurRadius: 20,
              offset: Offset(0, 12),
            ),
          ],
        ),
        child: child,
      ),
    );
  }
}
