import '../game/game_state.dart';
import '../models/move.dart';
import '../models/piece.dart';
import 'base_rule.dart';

class PieceTypeMovementRule extends MovementRule {
  final Set<PieceType> allowedTypes;

  PieceTypeMovementRule(this.allowedTypes);

  @override
  List<Move> apply(List<Move> moves, GameState state) {
    return moves
        .where((move) => allowedTypes.contains(move.piece.type))
        .toList();
  }
}

class DiagonalOnlyRule extends MovementRule {
  @override
  List<Move> apply(List<Move> moves, GameState state) {
    return moves.where((move) {
      return _isQueenOrBishop(move.piece.type) && move.deltaX == move.deltaY;
    }).toList();
  }

  bool _isQueenOrBishop(PieceType type) {
    return type == PieceType.queen || type == PieceType.bishop;
  }
}

class StraightOnlyRule extends MovementRule {
  @override
  List<Move> apply(List<Move> moves, GameState state) {
    return moves.where((move) {
      final isStraight = move.deltaX == 0 || move.deltaY == 0;
      return _isQueenOrRook(move.piece.type) && isStraight;
    }).toList();
  }

  bool _isQueenOrRook(PieceType type) {
    return type == PieceType.queen || type == PieceType.rook;
  }
}

class SingleStepRule extends MovementRule {
  @override
  List<Move> apply(List<Move> moves, GameState state) {
    return moves.where((move) => move.maxDistance <= 1).toList();
  }
}
