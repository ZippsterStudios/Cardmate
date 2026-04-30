import 'package:flutter/material.dart';

class TargetMark extends StatelessWidget {
  final bool capture;

  const TargetMark({super.key, required this.capture});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: capture ? 34 : 14,
      height: capture ? 34 : 14,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: capture ? const Color(0x22000000) : const Color(0x99D6B05F),
        border: capture
            ? Border.all(color: const Color(0xFFE9C66A), width: 2.4)
            : null,
        boxShadow: const [
          BoxShadow(color: Color(0x66000000), blurRadius: 4),
        ],
      ),
    );
  }
}
