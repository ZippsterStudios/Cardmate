import 'position.dart';

enum PieceType { pawn, knight, bishop, rook, queen, king }

class Piece {
  final PieceType type;
  final bool isWhite;
  Position position;

  Piece({required this.type, required this.isWhite, required this.position});

  Piece copy() {
    return Piece(type: type, isWhite: isWhite, position: position);
  }

  @override
  String toString() {
    final color = isWhite ? 'W' : 'B';
    return '$color${pieceTypeNotation(type)}';
  }
}

String pieceTypeNotation(PieceType type) {
  switch (type) {
    case PieceType.pawn:
      return 'P';
    case PieceType.knight:
      return 'N';
    case PieceType.bishop:
      return 'B';
    case PieceType.rook:
      return 'R';
    case PieceType.queen:
      return 'Q';
    case PieceType.king:
      return 'K';
  }
}
