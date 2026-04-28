import 'package:cardmate/game/move_pipeline.dart';
import 'package:cardmate/models/board.dart';
import 'package:cardmate/models/piece.dart';
import 'package:test/test.dart';

import 'helpers.dart';

void main() {
  group('base move generation', () {
    test('standard starting position gives each side 20 moves', () {
      final white = stateWith(board: Board.standard());
      final black = stateWith(board: Board.standard(), isWhiteTurn: false);

      expect(generateValidMoves(white), hasLength(20));
      expect(generateValidMoves(black), hasLength(20));
      expect(hasMove(generateValidMoves(white), 'e2', 'e4'), isTrue);
      expect(hasMove(generateValidMoves(white), 'b1', 'c3'), isTrue);
    });

    test('pawns move forward, double-step from start, and capture diagonally',
        () {
      final state = stateWith(
        board: boardWith([
          piece(PieceType.pawn, true, 4, 1),
          piece(PieceType.knight, false, 3, 2),
          piece(PieceType.bishop, false, 5, 2),
        ]),
      );

      final moves = generateValidMoves(state);
      expect(hasMove(moves, 'e2', 'e3'), isTrue);
      expect(hasMove(moves, 'e2', 'e4'), isTrue);
      expect(hasMove(moves, 'e2', 'd3', capture: true), isTrue);
      expect(hasMove(moves, 'e2', 'f3', capture: true), isTrue);
    });

    test('blocked pawns cannot move forward or double-step', () {
      final state = stateWith(
        board: boardWith([
          piece(PieceType.pawn, true, 4, 1),
          piece(PieceType.pawn, true, 4, 2),
        ]),
      );

      final moves = generateValidMoves(state);
      expect(hasMove(moves, 'e2', 'e3'), isFalse);
      expect(hasMove(moves, 'e2', 'e4'), isFalse);
    });

    test('black pawns move toward lower ranks', () {
      final state = stateWith(
        board: boardWith([
          piece(PieceType.pawn, false, 4, 6),
          piece(PieceType.knight, true, 3, 5),
        ]),
        isWhiteTurn: false,
      );

      final moves = generateValidMoves(state);
      expect(hasMove(moves, 'e7', 'e6'), isTrue);
      expect(hasMove(moves, 'e7', 'e5'), isTrue);
      expect(hasMove(moves, 'e7', 'd6', capture: true), isTrue);
    });

    test('knights jump, capture enemies, and do not capture allies', () {
      final state = stateWith(
        board: boardWith([
          piece(PieceType.knight, true, 3, 3),
          piece(PieceType.pawn, true, 5, 4),
          piece(PieceType.pawn, false, 5, 2),
        ]),
      );

      final moves = generateValidMoves(state);
      expect(hasMove(moves, 'd4', 'f3', capture: true), isTrue);
      expect(hasMove(moves, 'd4', 'f5'), isFalse);
      expect(moves.where((move) => move.from.toString() == 'd4'), hasLength(7));
    });

    test('sliding pieces stop at blockers and may capture first enemy', () {
      final state = stateWith(
        board: boardWith([
          piece(PieceType.rook, true, 3, 3),
          piece(PieceType.pawn, true, 3, 5),
          piece(PieceType.pawn, false, 5, 3),
        ]),
      );

      final moves = generateValidMoves(state);
      expect(hasMove(moves, 'd4', 'd5'), isTrue);
      expect(hasMove(moves, 'd4', 'd6'), isFalse);
      expect(hasMove(moves, 'd4', 'f4', capture: true), isTrue);
      expect(hasMove(moves, 'd4', 'g4'), isFalse);
    });

    test('king moves one square and cannot capture allied pieces', () {
      final state = stateWith(
        board: boardWith([
          piece(PieceType.king, true, 4, 4),
          piece(PieceType.pawn, true, 5, 5),
          piece(PieceType.pawn, false, 3, 3),
        ]),
      );

      final moves = generateValidMoves(state);
      expect(hasMove(moves, 'e5', 'd4', capture: true), isTrue);
      expect(hasMove(moves, 'e5', 'f6'), isFalse);
      expect(hasMove(moves, 'e5', 'e7'), isFalse);
    });
  });
}
