import '../../game/game_state.dart';
import '../../models/move.dart';
import '../../models/piece.dart';
import '../../rules/capture_rules.dart';
import 'board_copy.dart';
import 'cardmate_fen.dart';
import 'uci_engine.dart';

class TeacherMove {
  final Move move;
  final double valueTarget;

  const TeacherMove({required this.move, required this.valueTarget});
}

class EngineTeacher {
  final UciEngine engine;
  final int depth;

  const EngineTeacher({required this.engine, this.depth = 8});

  Future<TeacherMove> choose(GameState state, List<Move> moves) async {
    if (moves.isEmpty) throw ArgumentError('No legal moves to score.');
    var best = moves.first;
    var bestScore = await _scoreMove(state, best);
    for (final move in moves.skip(1)) {
      final score = await _scoreMove(state, move);
      if (score > bestScore) {
        best = move;
        bestScore = score;
      }
    }
    return TeacherMove(move: best, valueTarget: _normalize(bestScore));
  }

  Future<int> _scoreMove(GameState state, Move move) async {
    final immediate = terminalMoveScore(move);
    if (immediate != null) return immediate;

    final board = copyBoard(state.board)..applyMove(move);
    final fen = fenForBoard(board, whiteToMove: !state.isWhiteTurn);
    final score = await engine.evaluateFen(fen, depth: depth);
    final engineFromMover = -score.centipawns;
    return engineFromMover + _cardmateBonus(move);
  }

  int _cardmateBonus(Move move) {
    final captured = move.capturedPiece;
    if (captured == null) return 0;
    final capturedValue = pieceValue(captured.type);
    final movingValue = pieceValue(move.piece.type);
    final tradeValue = capturedValue - movingValue;
    return move.isOwnCapture ? -capturedValue * 120 : tradeValue * 25;
  }

  double _normalize(int centipawns) {
    final clamped = centipawns.clamp(-1200, 1200);
    return clamped / 1200;
  }
}

int? terminalMoveScore(Move move) {
  final captured = move.capturedPiece;
  if (captured?.type != PieceType.king) return null;
  return captured!.isWhite == move.piece.isWhite ? -100000 : 100000;
}
