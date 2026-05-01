import 'package:cardmate/cards/card_definitions.dart';
import 'package:cardmate/ai/teacher/cardmate_fen.dart';
import 'package:cardmate/ai/teacher/engine_teacher.dart';
import 'package:cardmate/game/game_state.dart';
import 'package:cardmate/models/board.dart';
import 'package:cardmate/models/move.dart';
import 'package:cardmate/models/piece.dart';
import 'package:cardmate/models/position.dart';
import 'package:cardmate/rules/capture_rules.dart';
import 'package:test/test.dart';

void main() {
  test('exports standard board as stockfish-readable FEN', () {
    final state = GameState(
      board: Board.standard(),
      isWhiteTurn: true,
      turnNumber: 1,
      activeCard: Cards.standardTurn,
    );

    expect(
      fenForState(state),
      'rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w - - 0 1',
    );
  });

  test('king captures receive terminal teacher scores', () {
    final whiteQueen = Piece(
      type: PieceType.queen,
      isWhite: true,
      position: const Position(4, 6),
    );
    final blackKing = Piece(
      type: PieceType.king,
      isWhite: false,
      position: const Position(4, 7),
    );
    final move = Move(
      from: whiteQueen.position,
      to: blackKing.position,
      piece: whiteQueen,
      capturedPiece: blackKing,
    );

    expect(pieceValue(move.capturedPiece!.type), greaterThan(0));
    expect(terminalMoveScore(move), 100000);
  });
}
