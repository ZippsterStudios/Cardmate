import '../cards/card.dart';
import '../models/board.dart';

class GameState {
  Board board;
  bool isWhiteTurn;
  int turnNumber;
  Card activeCard;
  bool isGameOver;
  bool? winnerIsWhite;

  GameState({
    required this.board,
    required this.isWhiteTurn,
    required this.turnNumber,
    required this.activeCard,
    this.isGameOver = false,
    this.winnerIsWhite,
  });

  bool get activeColor => isWhiteTurn;

  void finishByKingCapture({required bool capturedKingIsWhite}) {
    isGameOver = true;
    winnerIsWhite = !capturedKingIsWhite;
  }

  void endTurn() {
    if (isGameOver) return;
    isWhiteTurn = !isWhiteTurn;
    turnNumber++;
  }
}
