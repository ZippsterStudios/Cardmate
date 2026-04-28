import 'package:cardmate/ai/move_mapper.dart';
import 'package:cardmate/models/move.dart';
import 'package:cardmate/models/piece.dart';
import 'package:cardmate/models/position.dart';
import 'package:test/test.dart';

void main() {
  test('maps moves to stable indexes and back to squares', () {
    final move = Move(
      from: const Position(0, 1),
      to: const Position(0, 3),
      piece: Piece(
          type: PieceType.pawn, isWhite: true, position: const Position(0, 1)),
    );

    final index = moveToIndex(move);
    final squares = indexToMoveSquares(index);

    expect(index, inInclusiveRange(0, moveSpaceSize - 1));
    expect(squares.from, move.from);
    expect(squares.to, move.to);
  });

  test('masked probabilities only assign mass to valid moves', () {
    final piece = Piece(
        type: PieceType.rook, isWhite: true, position: const Position(0, 0));
    final moves = [
      Move(from: const Position(0, 0), to: const Position(0, 1), piece: piece),
      Move(from: const Position(0, 0), to: const Position(0, 2), piece: piece),
    ];

    final probabilities = maskedMoveProbabilities(
      List<double>.filled(moveSpaceSize, 0),
      moves,
      1,
    );

    expect(probabilities.reduce((a, b) => a + b), closeTo(1, 0.000001));
    expect(probabilities.where((value) => value > 0), hasLength(2));
  });
}
