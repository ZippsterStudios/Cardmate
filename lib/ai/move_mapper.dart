import 'dart:math';

import '../models/move.dart';
import '../models/position.dart';

const moveSpaceSize = 64 * 64;

int squareIndex(Position position) => position.y * 8 + position.x;

int moveToIndex(Move move) {
  return squareIndex(move.from) * 64 + squareIndex(move.to);
}

({Position from, Position to}) indexToMoveSquares(int index) {
  if (index < 0 || index >= moveSpaceSize) {
    throw RangeError.range(index, 0, moveSpaceSize - 1, 'index');
  }
  final from = index ~/ 64;
  final to = index % 64;
  return (
    from: Position(from % 8, from ~/ 8),
    to: Position(to % 8, to ~/ 8),
  );
}

List<double> oneHotMovePolicy(int moveIndex) {
  final policy = List<double>.filled(moveSpaceSize, 0);
  policy[moveIndex] = 1;
  return policy;
}

List<double> maskedMoveProbabilities(
  List<double> logits,
  List<Move> validMoves,
  double temperature,
) {
  if (validMoves.isEmpty) return List<double>.filled(moveSpaceSize, 0);

  final safeTemperature = max(temperature, 0.01);
  final validIndexes = validMoves.map(moveToIndex).toSet().toList();
  final maxLogit =
      validIndexes.map((index) => logits[index] / safeTemperature).reduce(max);

  final probabilities = List<double>.filled(moveSpaceSize, 0);
  var total = 0.0;
  for (final index in validIndexes) {
    final value = exp((logits[index] / safeTemperature) - maxLogit);
    probabilities[index] = value;
    total += value;
  }

  if (total == 0) {
    final uniform = 1 / validIndexes.length;
    for (final index in validIndexes) {
      probabilities[index] = uniform.toDouble();
    }
    return probabilities;
  }

  for (final index in validIndexes) {
    probabilities[index] /= total;
  }
  return probabilities;
}

Move sampleMove(
    List<Move> validMoves, List<double> probabilities, Random random) {
  final roll = random.nextDouble();
  var cumulative = 0.0;
  for (final move in validMoves) {
    cumulative += probabilities[moveToIndex(move)];
    if (roll <= cumulative) return move;
  }
  return validMoves.last;
}
