import 'package:flutter/material.dart';

class BoardCoordinates extends StatelessWidget {
  const BoardCoordinates({super.key});

  @override
  Widget build(BuildContext context) {
    const style = TextStyle(
      color: Color(0xFFD6A84B),
      fontWeight: FontWeight.w800,
      fontSize: 14,
    );
    return IgnorePointer(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final cell = constraints.maxHeight / 8;
          return Stack(
            clipBehavior: Clip.none,
            children: [
              for (var rank = 0; rank < 8; rank++)
                Positioned(
                  left: -20,
                  top: (7 - rank) * cell + cell / 2 - 10,
                  height: 20,
                  child: Text('${rank + 1}', style: style),
                ),
              const Positioned(
                left: 0,
                right: 0,
                bottom: -24,
                child: _FileLabels(style: style),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _FileLabels extends StatelessWidget {
  final TextStyle style;

  const _FileLabels({required this.style});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final label in const ['A', 'B', 'C', 'D', 'E', 'F', 'G', 'H'])
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(label, style: style),
            ),
          ),
      ],
    );
  }
}
