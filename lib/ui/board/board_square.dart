import 'package:flutter/material.dart';

import '../../models/piece.dart';
import '../../models/position.dart';
import 'piece_glyph.dart';
import 'target_mark.dart';

class BoardSquare extends StatelessWidget {
  final Position position;
  final Piece? piece;
  final bool selected;
  final bool lastMove;
  final bool legalTarget;
  final bool showPiece;
  final VoidCallback onTap;

  const BoardSquare({
    super.key,
    required this.position,
    required this.piece,
    required this.selected,
    required this.lastMove,
    required this.legalTarget,
    this.showPiece = true,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: _squareDecoration(),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Stack(
            fit: StackFit.expand,
            children: [
              const _SquareSheen(),
              if (selected) const ColoredBox(color: Color(0x66D6A84B)),
              if (lastMove) const ColoredBox(color: Color(0x4472A98F)),
              if (legalTarget)
                Center(child: TargetMark(capture: piece != null)),
              if (showPiece && piece != null)
                Center(child: PieceGlyph(piece: piece!)),
            ],
          ),
        ),
      ),
    );
  }

  BoxDecoration _squareDecoration() {
    final dark = (position.x + position.y).isEven;
    return BoxDecoration(
      image: DecorationImage(
        image: AssetImage(
          dark
              ? 'assets/images/board/dark_square.jpg'
              : 'assets/images/board/light_square.jpg',
        ),
        fit: BoxFit.cover,
        colorFilter: ColorFilter.mode(
          dark ? const Color(0x55000000) : const Color(0x22FFE7B8),
          BlendMode.srcATop,
        ),
      ),
      border: Border.all(color: const Color(0x6630180A), width: 0.5),
    );
  }
}

class _SquareSheen extends StatelessWidget {
  const _SquareSheen();

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: Alignment(-0.45, -0.6),
          radius: 0.9,
          colors: [Color(0x12FFFFFF), Color(0x00000000)],
        ),
      ),
    );
  }
}
