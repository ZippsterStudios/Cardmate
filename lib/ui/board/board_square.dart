import 'package:flutter/material.dart';

import '../../models/piece.dart';
import '../../models/position.dart';
import '../styles/style_scope.dart';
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
    final style = StyleScope.of(context);
    return DecoratedBox(
      decoration: _squareDecoration(style),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Stack(
            fit: StackFit.expand,
            children: [
              const _SquareSheen(),
              if (lastMove)
                ColoredBox(color: style.accent.withValues(alpha: 0.35)),
              if (selectable && !selected)
                _SelectableOriginMark(color: style.primary),
              if (selected) _SelectedMark(style: style),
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

  BoxDecoration _squareDecoration(dynamic style) {
    final dark = (position.x + position.y).isEven;
    final asset = dark ? style.darkSquareAsset : style.lightSquareAsset;
    return BoxDecoration(
      color: dark ? style.boardDark : style.boardLight,
      image: asset == null
          ? null
          : DecorationImage(
              image: AssetImage(asset),
              fit: BoxFit.cover,
              colorFilter: ColorFilter.mode(
                dark ? const Color(0x55000000) : const Color(0x22FFE7B8),
                BlendMode.srcATop,
              ),
            ),
      border: Border.all(color: style.panelBorder.withValues(alpha: 0.25)),
    );
  }
}

class _SelectedMark extends StatelessWidget {
  final dynamic style;

  const _SelectedMark({required this.style});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: style.selected,
        border: Border.all(color: style.primary, width: 2),
        boxShadow: [
          BoxShadow(
              color: style.primary.withValues(alpha: 0.45), blurRadius: 10),
        ],
      ),
    );
  }
}

class _SelectableOriginMark extends StatelessWidget {
  final Color color;

  const _SelectableOriginMark({required this.color});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: FractionallySizedBox(
        widthFactor: 0.78,
        heightFactor: 0.78,
        child: DecoratedBox(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withValues(alpha: 0.08),
            border:
                Border.all(color: color.withValues(alpha: 0.55), width: 1.4),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2), blurRadius: 5),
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
