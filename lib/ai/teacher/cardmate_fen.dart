import '../../game/game_state.dart';
import '../../models/board.dart';
import '../../models/piece.dart';

String fenForState(GameState state) {
  return fenForBoard(state.board, whiteToMove: state.isWhiteTurn);
}

String fenForBoard(Board board, {required bool whiteToMove}) {
  final ranks = <String>[];
  for (var y = 7; y >= 0; y--) {
    final row = StringBuffer();
    var empty = 0;
    for (var x = 0; x < 8; x++) {
      final piece = board.grid[y][x];
      if (piece == null) {
        empty++;
        continue;
      }
      if (empty > 0) {
        row.write(empty);
        empty = 0;
      }
      row.write(_pieceLetter(piece));
    }
    if (empty > 0) row.write(empty);
    ranks.add(row.toString());
  }
  final side = whiteToMove ? 'w' : 'b';
  return '${ranks.join('/')} $side - - 0 1';
}

String _pieceLetter(Piece piece) {
  final letter = switch (piece.type) {
    PieceType.pawn => 'p',
    PieceType.knight => 'n',
    PieceType.bishop => 'b',
    PieceType.rook => 'r',
    PieceType.queen => 'q',
    PieceType.king => 'k',
  };
  return piece.isWhite ? letter.toUpperCase() : letter;
}
