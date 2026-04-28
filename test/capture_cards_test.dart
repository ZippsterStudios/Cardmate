import 'package:cardmate/cards/card_definitions.dart';
import 'package:cardmate/game/move_pipeline.dart';
import 'package:cardmate/models/piece.dart';
import 'package:test/test.dart';

import 'helpers.dart';

void main() {
  group('capture cards', () {
    test('Ruthless Freedom allows self-captures', () {
      final state = stateWith(
        card: Cards.ruthlessFreedom,
        board: boardWith([
          piece(PieceType.rook, true, 0, 1),
          piece(PieceType.pawn, true, 1, 1),
        ]),
      );

      expect(hasMove(generateValidMoves(state), 'a2', 'b2', capture: true),
          isTrue);
    });

    test('Ruthless Freedom supports self-captures by all movement families',
        () {
      final state = stateWith(
        card: Cards.ruthlessFreedom,
        board: boardWith([
          piece(PieceType.pawn, true, 4, 1),
          piece(PieceType.pawn, true, 3, 2),
          piece(PieceType.knight, true, 1, 0),
          piece(PieceType.pawn, true, 2, 2),
          piece(PieceType.bishop, true, 5, 0),
          piece(PieceType.pawn, true, 6, 1),
          piece(PieceType.queen, true, 4, 4),
          piece(PieceType.pawn, true, 4, 6),
          piece(PieceType.king, true, 0, 4),
          piece(PieceType.pawn, true, 1, 5),
        ]),
      );

      final moves = generateValidMoves(state);
      expect(hasMove(moves, 'e2', 'd3', capture: true), isTrue);
      expect(hasMove(moves, 'b1', 'c3', capture: true), isTrue);
      expect(hasMove(moves, 'f1', 'g2', capture: true), isTrue);
      expect(hasMove(moves, 'e5', 'e7', capture: true), isTrue);
      expect(hasMove(moves, 'a5', 'b6', capture: true), isTrue);
    });

    test('Bloodlust keeps only captures when any capture exists', () {
      final state = stateWith(
        card: Cards.bloodlust,
        board: boardWith([
          piece(PieceType.rook, true, 0, 0),
          piece(PieceType.knight, false, 0, 2),
        ]),
      );

      final moves = generateValidMoves(state);
      expect(moves, isNotEmpty);
      expect(moves.every((move) => move.isCapture), isTrue);
    });

    test('Bloodlust leaves normal moves when no captures exist', () {
      final state = stateWith(
        card: Cards.bloodlust,
        board: boardWith([piece(PieceType.knight, true, 3, 3)]),
      );

      final moves = generateValidMoves(state);
      expect(moves, isNotEmpty);
      expect(moves.every((move) => !move.isCapture), isTrue);
    });

    test('Pacifist removes all captures', () {
      final state = stateWith(
        card: Cards.pacifist,
        board: boardWith([
          piece(PieceType.rook, true, 0, 0),
          piece(PieceType.knight, false, 0, 2),
        ]),
      );

      expect(
          generateValidMoves(state).every((move) => !move.isCapture), isTrue);
    });

    test('Equal Trade allows only captures with matching values', () {
      final state = stateWith(
        card: Cards.equalTrade,
        board: boardWith([
          piece(PieceType.rook, true, 0, 0),
          piece(PieceType.rook, false, 0, 3),
          piece(PieceType.knight, false, 3, 0),
        ]),
      );

      final moves = generateValidMoves(state);
      expect(hasMove(moves, 'a1', 'a4', capture: true), isTrue);
      expect(hasMove(moves, 'a1', 'd1', capture: true), isFalse);
      expect(moves.every((move) => move.isCapture), isTrue);
    });
  });
}
