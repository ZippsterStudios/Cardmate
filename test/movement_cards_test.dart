import 'package:cardmate/cards/card.dart';
import 'package:cardmate/cards/card_definitions.dart';
import 'package:cardmate/game/move_pipeline.dart';
import 'package:cardmate/models/board.dart';
import 'package:cardmate/models/piece.dart';
import 'package:test/test.dart';

import 'helpers.dart';

void main() {
  group('movement restriction cards', () {
    test('piece family cards allow only their configured piece types', () {
      final board = _mixedPieceBoard();

      expect(_typesFor(Cards.pawnOnly, board), {PieceType.pawn});
      expect(_typesFor(Cards.knightOnly, board), {PieceType.knight});
      expect(
          _typesFor(Cards.royalOnly, board), {PieceType.queen, PieceType.king});
      expect(_typesFor(Cards.heavyPieces, board),
          {PieceType.rook, PieceType.queen});
      expect(_typesFor(Cards.lightPieces, board),
          {PieceType.bishop, PieceType.knight});
    });

    test('Pawn Only returns no moves when no pawn moves exist', () {
      final state = stateWith(
        card: Cards.pawnOnly,
        board: boardWith([piece(PieceType.rook, true, 0, 0)]),
      );

      expect(generateValidMoves(state), isEmpty);
    });

    test('Diagonal Only allows bishop and queen diagonal moves', () {
      final state = stateWith(
        card: Cards.diagonalOnly,
        board: boardWith([
          piece(PieceType.bishop, true, 2, 2),
          piece(PieceType.queen, true, 4, 4),
          piece(PieceType.rook, true, 0, 0),
        ]),
      );

      final moves = generateValidMoves(state);
      expect(moves.every((move) => move.deltaX == move.deltaY), isTrue);
      expect(moves.map((move) => move.piece.type).toSet(), {
        PieceType.bishop,
        PieceType.queen,
      });
    });

    test('Straight Only allows only rook and queen orthogonal moves', () {
      final state = stateWith(
        card: Cards.straightOnly,
        board: boardWith([
          piece(PieceType.pawn, true, 0, 1),
          piece(PieceType.rook, true, 2, 2),
          piece(PieceType.queen, true, 4, 4),
          piece(PieceType.king, true, 7, 3),
          piece(PieceType.bishop, true, 0, 0),
        ]),
      );

      final moves = generateValidMoves(state);
      expect(
          moves.every((move) => move.deltaX == 0 || move.deltaY == 0), isTrue);
      expect(hasMove(moves, 'a2', 'a3'), isFalse);
      expect(moves.map((move) => move.piece.type).toSet(), {
        PieceType.rook,
        PieceType.queen,
      });
    });

    test('Single Step limits moves to distance one', () {
      final state = stateWith(
        card: Cards.singleStep,
        board: boardWith([piece(PieceType.queen, true, 3, 3)]),
      );

      expect(generateValidMoves(state).every((move) => move.maxDistance == 1),
          isTrue);
    });

    test('No Pawns and No Royals exclude configured piece types', () {
      final board = _mixedPieceBoard();

      expect(_typesFor(Cards.noPawns, board).contains(PieceType.pawn), isFalse);
      expect(
          _typesFor(Cards.noRoyals, board).contains(PieceType.queen), isFalse);
      expect(
          _typesFor(Cards.noRoyals, board).contains(PieceType.king), isFalse);
    });
  });
}

Board _mixedPieceBoard() {
  return boardWith([
    piece(PieceType.pawn, true, 0, 1),
    piece(PieceType.knight, true, 1, 0),
    piece(PieceType.bishop, true, 2, 3),
    piece(PieceType.rook, true, 3, 3),
    piece(PieceType.queen, true, 4, 3),
    piece(PieceType.king, true, 7, 3),
  ]);
}

Set<PieceType> _typesFor(Card card, Board board) {
  return generateValidMoves(stateWith(card: card, board: board))
      .map((move) => move.piece.type)
      .toSet();
}
