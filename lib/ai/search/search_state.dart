import '../../cards/card_definitions.dart';
import '../../game/game_state.dart';
import '../../models/board_copy.dart';
import '../../models/move.dart';
import '../../models/piece.dart';

GameState stateAfterMove(GameState state, Move move) {
  final board = copyBoard(state.board)..applyMove(move);
  final next = GameState(
    board: board,
    isWhiteTurn: !state.isWhiteTurn,
    turnNumber: state.turnNumber + 1,
    activeCard: Cards.standardTurn,
  );
  if (move.capturedPiece?.type == PieceType.king) {
    next.finishByKingCapture(capturedKingIsWhite: move.capturedPiece!.isWhite);
  }
  return next;
}

bool hasKing(GameState state, bool isWhite) {
  return state.board.piecesForColor(isWhite).any((piece) {
    return piece.type == PieceType.king;
  });
}
