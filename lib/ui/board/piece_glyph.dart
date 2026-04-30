import 'package:flutter/material.dart';

import '../../models/piece.dart';
import 'pawn_icon.dart';
import 'piece_asset.dart';
import 'piece_render_style.dart';

class PieceGlyph extends StatelessWidget {
  final Piece piece;
  final PieceRenderStyle style;

  const PieceGlyph({
    super.key,
    required this.piece,
    this.style = PieceRenderConfig.current,
  });

  @override
  Widget build(BuildContext context) {
    return switch (style) {
      PieceRenderStyle.fantasyAssets => _FantasyAssetPiece(piece: piece),
      PieceRenderStyle.cleanSymbols => _CleanSymbolPiece(piece: piece),
    };
  }
}

class _FantasyAssetPiece extends StatelessWidget {
  final Piece piece;

  const _FantasyAssetPiece({required this.piece});

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      widthFactor: 1.08,
      heightFactor: 1.08,
      child: Stack(
        fit: StackFit.expand,
        children: [
          DecoratedBox(decoration: BoxDecoration(gradient: _pieceGlow())),
          Image.asset(
            pieceAssetPath(piece),
            fit: BoxFit.contain,
            filterQuality: FilterQuality.high,
          ),
        ],
      ),
    );
  }

  RadialGradient _pieceGlow() {
    return RadialGradient(
      colors: piece.isWhite
          ? const [Color(0x55000000), Color(0x00000000)]
          : const [Color(0x44D6A84B), Color(0x00000000)],
    );
  }
}

class _CleanSymbolPiece extends StatelessWidget {
  final Piece piece;

  const _CleanSymbolPiece({required this.piece});

  @override
  Widget build(BuildContext context) {
    final fill =
        piece.isWhite ? const Color(0xFFFFEFD2) : const Color(0xFF080806);
    final stroke =
        piece.isWhite ? const Color(0xFF4A2A12) : const Color(0xFFD5A648);
    if (piece.type == PieceType.pawn) {
      return FractionallySizedBox(
        widthFactor: 0.74,
        heightFactor: 0.74,
        child: PawnIcon(fill: fill, stroke: stroke),
      );
    }
    return FractionallySizedBox(
      widthFactor: 0.86,
      heightFactor: 0.86,
      child: FittedBox(
        fit: BoxFit.contain,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Text(_symbolFor(piece), style: _strokeStyle(piece, stroke)),
            Text(_symbolFor(piece), style: _fillStyle(fill)),
          ],
        ),
      ),
    );
  }

  TextStyle _strokeStyle(Piece piece, Color color) {
    return TextStyle(
      fontFamily: 'Segoe UI Symbol',
      fontWeight: FontWeight.w700,
      height: 1,
      foreground: Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = piece.isWhite ? 2.0 : 1.7
        ..color = color,
    );
  }

  TextStyle _fillStyle(Color color) {
    return TextStyle(
      color: color,
      fontFamily: 'Segoe UI Symbol',
      fontWeight: FontWeight.w700,
      height: 1,
      shadows: const [
        Shadow(color: Color(0x99000000), blurRadius: 3, offset: Offset(0, 2)),
      ],
    );
  }

  String _symbolFor(Piece piece) {
    final codePoint = switch (piece.type) {
      PieceType.pawn => 0x265F,
      PieceType.knight => 0x265E,
      PieceType.bishop => 0x265D,
      PieceType.rook => 0x265C,
      PieceType.queen => 0x265B,
      PieceType.king => 0x265A,
    };
    return String.fromCharCodes([codePoint, 0xFE0E]);
  }
}
