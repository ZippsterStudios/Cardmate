import 'package:flutter/material.dart';

class TargetMark extends StatelessWidget {
  final bool capture;

  const TargetMark({super.key, required this.capture});

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      widthFactor: capture ? 0.72 : 0.22,
      heightFactor: capture ? 0.72 : 0.22,
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: capture ? const Color(0x08000000) : const Color(0x88D6B05F),
          border: capture
              ? Border.all(color: const Color(0xCCE9C66A), width: 2)
              : Border.all(color: const Color(0x66FFF2BF), width: 1),
          boxShadow: const [
            BoxShadow(color: Color(0x55000000), blurRadius: 5),
          ],
        ),
      ),
    );
  }
}
