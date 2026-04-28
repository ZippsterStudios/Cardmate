import '../game/game_state.dart';
import '../models/move.dart';
import '../models/piece.dart';
import '../move_generation/own_capture_moves.dart';
import 'base_rule.dart';

class RuthlessFreedomRule extends CaptureRule {
  @override
  List<Move> apply(List<Move> moves, GameState state) {
    return [...moves, ...generateOwnCaptureMoves(state)];
  }
}

class BloodlustRule extends CaptureRule {
  @override
  List<Move> apply(List<Move> moves, GameState state) {
    final captures = moves.where((move) => move.isCapture).toList();
    return captures.isEmpty ? moves : captures;
  }
}

class PacifistRule extends CaptureRule {
  @override
  List<Move> apply(List<Move> moves, GameState state) {
    return moves.where((move) => !move.isCapture).toList();
  }
}

class EqualTradeRule extends CaptureRule {
  @override
  List<Move> apply(List<Move> moves, GameState state) {
    return moves.where((move) {
      final captured = move.capturedPiece;
      return captured != null &&
          pieceValue(move.piece.type) == pieceValue(captured.type);
    }).toList();
  }
}

class ColdBloodedKillerRule extends CaptureRule implements ExtraMoveRule {
  @override
  List<Move> apply(List<Move> moves, GameState state) => moves;

  @override
  bool grantsExtraMove(Move move, GameState state) => move.isCapture;
}

class CalculatedSacrificeRule extends CaptureRule implements ExtraMoveRule {
  @override
  List<Move> apply(List<Move> moves, GameState state) => moves;

  @override
  bool grantsExtraMove(Move move, GameState state) => move.isOwnCapture;
}

int pieceValue(PieceType type) {
  switch (type) {
    case PieceType.pawn:
      return 1;
    case PieceType.knight:
    case PieceType.bishop:
      return 3;
    case PieceType.rook:
      return 5;
    case PieceType.queen:
      return 9;
    case PieceType.king:
      return 100;
  }
}
