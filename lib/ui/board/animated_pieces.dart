import 'package:flutter/material.dart';

import '../../models/board.dart';
import '../../models/piece.dart';
import 'piece_glyph.dart';

class AnimatedPieces extends StatelessWidget {
  final Board board;

  const AnimatedPieces({super.key, required this.board});

  @override
  Widget build(BuildContext context) {
    final pieces = board.grid.expand((row) => row).whereType<Piece>();
    return IgnorePointer(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final cell = constraints.maxWidth / 8;
          return Stack(
            children: [
              for (final piece in pieces)
                AnimatedPositioned(
                  key: ValueKey(piece),
                  duration: const Duration(milliseconds: 280),
                  curve: Curves.easeOutCubic,
                  left: piece.position.x * cell,
                  top: (7 - piece.position.y) * cell,
                  width: cell,
                  height: cell,
                  child: PieceGlyph(piece: piece),
                ),
            ],
          );
        },
      ),
    );
  }
}
