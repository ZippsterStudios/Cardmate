import 'package:flutter/material.dart';

class BoardCoordinates extends StatelessWidget {
  final bool compact;

  const BoardCoordinates({super.key, this.compact = false});

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      color: const Color(0xFFD6A84B),
      fontWeight: FontWeight.w800,
      fontSize: compact ? 12 : 14,
    );
    final rankLeft = compact ? -16.0 : -20.0;
    final fileBottom = compact ? -20.0 : -24.0;
    return IgnorePointer(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final cell = constraints.maxHeight / 8;
          return Stack(
            clipBehavior: Clip.none,
            children: [
              for (var rank = 0; rank < 8; rank++)
                Positioned(
                  left: rankLeft,
                  top: (7 - rank) * cell + cell / 2 - 10,
                  height: 20,
                  child: Text('${rank + 1}', style: style),
                ),
              Positioned(
                left: 0,
                right: 0,
                bottom: fileBottom,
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
