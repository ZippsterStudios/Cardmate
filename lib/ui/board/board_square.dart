import 'package:flutter/material.dart';

import '../../models/piece.dart';
import '../../models/position.dart';
import 'piece_asset.dart';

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
    final dark = (position.x + position.y).isEven;
    return DecoratedBox(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(
            dark
                ? 'assets/images/board/dark_square.jpg'
                : 'assets/images/board/light_square.jpg',
          ),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            dark ? const Color(0x33000000) : const Color(0x18FFFFFF),
            BlendMode.srcATop,
          ),
        ),
        border: Border.all(color: const Color(0x4430180A), width: 0.5),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Stack(
            fit: StackFit.expand,
            children: [
              const _SquareSheen(),
              if (selected) const ColoredBox(color: Color(0x77F2B94B)),
              if (lastMove) const ColoredBox(color: Color(0x5572A98F)),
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
}

class PieceGlyph extends StatelessWidget {
  final Piece piece;

  const PieceGlyph({super.key, required this.piece});

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      widthFactor: 1.14,
      heightFactor: 1.14,
      child: Stack(
        fit: StackFit.expand,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                colors: piece.isWhite
                    ? const [Color(0x66000000), Color(0x00000000)]
                    : const [Color(0x55D6A84B), Color(0x00000000)],
              ),
            ),
          ),
          Image.asset(
            pieceAssetPath(piece),
            fit: BoxFit.contain,
            filterQuality: FilterQuality.high,
          ),
        ],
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
          colors: [Color(0x18FFFFFF), Color(0x00000000)],
        ),
      ),
    );
  }
}

class TargetMark extends StatelessWidget {
  final bool capture;

  const TargetMark({super.key, required this.capture});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: capture ? 42 : 18,
      height: capture ? 42 : 18,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: capture ? Colors.transparent : const Color(0xAA72A98F),
        border: capture
            ? Border.all(color: const Color(0xFFE35D5D), width: 4)
            : null,
      ),
    );
  }
}
