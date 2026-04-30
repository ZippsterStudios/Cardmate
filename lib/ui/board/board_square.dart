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
  final bool selectable;
  final bool legalTarget;
  final bool legalTargetCapture;
  final bool showPiece;
  final VoidCallback onTap;

  const BoardSquare({
    super.key,
    required this.position,
    required this.piece,
    required this.selected,
    required this.lastMove,
    this.selectable = false,
    required this.legalTarget,
    this.legalTargetCapture = false,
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
              if (lastMove) const ColoredBox(color: Color(0x4472A98F)),
              if (selectable && !selected) const _SelectableOriginMark(),
              if (selected) const _SelectedMark(),
              if (legalTarget)
                Center(child: TargetMark(capture: legalTargetCapture)),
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

class _SelectedMark extends StatelessWidget {
  const _SelectedMark();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0x55D6A84B),
        border: Border.all(color: const Color(0xFFE9C66A), width: 2),
        boxShadow: const [
          BoxShadow(color: Color(0x99D6A84B), blurRadius: 10),
        ],
      ),
    );
  }
}

class _SelectableOriginMark extends StatelessWidget {
  const _SelectableOriginMark();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: FractionallySizedBox(
        widthFactor: 0.78,
        heightFactor: 0.78,
        child: DecoratedBox(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0x11000000),
            border: Border.all(color: const Color(0x99D6A84B), width: 1.4),
            boxShadow: const [
              BoxShadow(color: Color(0x55000000), blurRadius: 5),
            ],
          ),
        ),
      ),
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
