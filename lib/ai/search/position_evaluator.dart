import '../../cards/card_definitions.dart';
import '../../game/game_state.dart';
import '../../game/move_pipeline.dart';
import '../../models/move.dart';
import '../../models/piece.dart';
import '../../rules/capture_rules.dart';
import 'search_state.dart';

class PositionEvaluator {
  const PositionEvaluator();

  int evaluate(GameState state, bool perspectiveIsWhite) {
    if (!hasKing(state, perspectiveIsWhite)) return -100000;
    if (!hasKing(state, !perspectiveIsWhite)) return 100000;
    final material = _material(state, perspectiveIsWhite);
    final threats = _capturePressure(state, perspectiveIsWhite);
    final mobility = _mobility(state, perspectiveIsWhite) * 3;
    final pawns = _pawnProgress(state, perspectiveIsWhite);
    return material + threats + mobility + pawns;
  }

  int moveScore(GameState state, Move move, bool perspectiveIsWhite) {
    final captured = move.capturedPiece;
    var score = 0;
    if (captured?.type == PieceType.king) return 100000;
    if (captured != null) {
      final capturedValue = pieceValue(captured.type) * 100;
      final movingValue = pieceValue(move.piece.type) * 35;
      score += move.isOwnCapture ? -capturedValue * 2 : capturedValue;
      score -= movingValue;
    }
    final y = move.to.y;
    if (move.piece.type == PieceType.pawn) {
      score += move.piece.isWhite ? y * 6 : (7 - y) * 6;
    }
    return move.piece.isWhite == perspectiveIsWhite ? score : -score;
  }

  int _material(GameState state, bool perspectiveIsWhite) {
    var score = 0;
    for (final row in state.board.grid) {
      for (final piece in row.whereType<Piece>()) {
        final value = pieceValue(piece.type) * 100;
        score += piece.isWhite == perspectiveIsWhite ? value : -value;
      }
    }
    return score;
  }

  int _capturePressure(GameState state, bool perspectiveIsWhite) {
    return _captureScore(state, perspectiveIsWhite) -
        _captureScore(state, !perspectiveIsWhite);
  }

  int _captureScore(GameState state, bool isWhite) {
    final moves = generateValidMoves(_standardState(state, isWhite));
    var score = 0;
    for (final move in moves.where((move) => move.isCapture)) {
      score += pieceValue(move.capturedPiece!.type) * 35;
    }
    return score;
  }

  int _mobility(GameState state, bool perspectiveIsWhite) {
    return generateValidMoves(_standardState(state, perspectiveIsWhite))
            .length -
        generateValidMoves(_standardState(state, !perspectiveIsWhite)).length;
  }

  int _pawnProgress(GameState state, bool perspectiveIsWhite) {
    var score = 0;
    for (final row in state.board.grid) {
      for (final piece in row.whereType<Piece>()) {
        if (piece.type != PieceType.pawn) continue;
        final progress =
            piece.isWhite ? piece.position.y : 7 - piece.position.y;
        score +=
            piece.isWhite == perspectiveIsWhite ? progress * 8 : -progress * 8;
      }
    }
    return score;
  }

  GameState _standardState(GameState state, bool isWhiteTurn) {
    return GameState(
      board: state.board,
      isWhiteTurn: isWhiteTurn,
      turnNumber: state.turnNumber,
      activeCard: Cards.standardTurn,
    );
  }
}
