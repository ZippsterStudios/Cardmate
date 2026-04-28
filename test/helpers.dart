import 'package:cardmate/cards/card.dart';
import 'package:cardmate/cards/card_definitions.dart';
import 'package:cardmate/game/game_state.dart';
import 'package:cardmate/models/board.dart';
import 'package:cardmate/models/move.dart';
import 'package:cardmate/models/piece.dart';
import 'package:cardmate/models/position.dart';

Piece piece(PieceType type, bool isWhite, int x, int y) {
  return Piece(type: type, isWhite: isWhite, position: Position(x, y));
}

Board boardWith(List<Piece> pieces) {
  final board = Board.empty();
  for (final piece in pieces) {
    board.placePiece(piece);
  }
  return board;
}

GameState stateWith({
  required Board board,
  bool isWhiteTurn = true,
  Card? card,
}) {
  return GameState(
    board: board,
    isWhiteTurn: isWhiteTurn,
    turnNumber: 1,
    activeCard: card ?? Cards.standardTurn,
  );
}

bool hasMove(List<Move> moves, String from, String to, {bool? capture}) {
  return moves.any((move) {
    final matchesSquares =
        move.from.toString() == from && move.to.toString() == to;
    final matchesCapture = capture == null || move.isCapture == capture;
    return matchesSquares && matchesCapture;
  });
}
