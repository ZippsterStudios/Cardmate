import '../../models/piece.dart';

String pieceAssetPath(Piece piece) {
  final color = piece.isWhite ? 'white' : 'black';
  final type = switch (piece.type) {
    PieceType.pawn => 'pawn',
    PieceType.knight => 'knight',
    PieceType.bishop => 'bishop',
    PieceType.rook => 'rook',
    PieceType.queen => 'queen',
    PieceType.king => 'king',
  };
  return 'assets/images/pieces/${color}_$type.png';
}
