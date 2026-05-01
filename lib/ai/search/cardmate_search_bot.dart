import '../../cards/card_definitions.dart';
import '../../game/game_state.dart';
import '../../game/move_pipeline.dart';
import '../../models/move.dart';
import '../../models/piece.dart';
import '../../rules/base_rule.dart';
import 'position_evaluator.dart';
import 'search_config.dart';
import 'search_state.dart';

class CardmateSearchBot {
  final SearchConfig config;
  final PositionEvaluator evaluator;

  const CardmateSearchBot({
    required this.config,
    this.evaluator = const PositionEvaluator(),
  });

  Move chooseMove(GameState state, List<Move> validMoves) {
    if (validMoves.isEmpty) {
      throw ArgumentError('Bot cannot choose from an empty move list.');
    }
    final perspective = state.isWhiteTurn;
    final ranked = _rankedMoves(state, validMoves, perspective);
    var best = ranked.first;
    var bestScore = _scoreRootMove(state, best, perspective);
    for (final move in ranked.skip(1)) {
      final moveScore = _scoreRootMove(state, move, perspective);
      if (moveScore <= bestScore) continue;
      best = move;
      bestScore = moveScore;
    }
    return best;
  }

  int _scoreRootMove(GameState state, Move move, bool perspective) {
    final terminal = _terminalScore(move, perspective);
    if (terminal != null) return terminal;
    final next = stateAfterMove(state, move);
    var score = evaluator.evaluate(next, perspective);
    score += evaluator.moveScore(state, move, perspective);
    if (_grantsExtraMove(state, move)) score += 140;
    if (config.depth > 0 && !_grantsExtraMove(state, move)) {
      score = _minimax(
        next,
        perspective,
        depth: config.depth,
        maximizing: false,
      );
    }
    return score + _noise(move);
  }

  int _minimax(
    GameState state,
    bool perspective, {
    required int depth,
    required bool maximizing,
  }) {
    if (depth <= 0 || state.isGameOver) {
      return evaluator.evaluate(state, perspective);
    }
    final moves = _futureMoves(state);
    if (moves.isEmpty) return evaluator.evaluate(state, perspective);
    final ranked = _rankedMoves(state, moves, state.isWhiteTurn);
    if (maximizing) {
      return ranked.map((move) {
        return _scoreFutureMove(state, move, perspective, depth, true);
      }).reduce((a, b) => a > b ? a : b);
    }
    return ranked.map((move) {
      return _scoreFutureMove(state, move, perspective, depth, false);
    }).reduce((a, b) => a < b ? a : b);
  }

  int _scoreFutureMove(
    GameState state,
    Move move,
    bool perspective,
    int depth,
    bool maximizing,
  ) {
    final terminal = _terminalScore(move, perspective);
    if (terminal != null) return terminal;
    final next = stateAfterMove(state, move);
    return _minimax(
      next,
      perspective,
      depth: depth - 1,
      maximizing: !maximizing,
    );
  }

  List<Move> _futureMoves(GameState state) {
    return generateValidMoves(GameState(
      board: state.board,
      isWhiteTurn: state.isWhiteTurn,
      turnNumber: state.turnNumber,
      activeCard: Cards.standardTurn,
    ));
  }

  List<Move> _rankedMoves(
    GameState state,
    List<Move> moves,
    bool perspective,
  ) {
    final ranked = [...moves]..sort((a, b) {
        final scoreA = evaluator.moveScore(state, a, perspective);
        final scoreB = evaluator.moveScore(state, b, perspective);
        return scoreB.compareTo(scoreA);
      });
    return ranked.take(config.beamWidth).toList();
  }

  int? _terminalScore(Move move, bool perspective) {
    final captured = move.capturedPiece;
    if (captured?.type != PieceType.king) return null;
    final winnerIsPerspective = captured!.isWhite != perspective;
    return winnerIsPerspective ? 100000 : -100000;
  }

  bool _grantsExtraMove(GameState state, Move move) {
    return state.activeCard.rules.whereType<ExtraMoveRule>().any((rule) {
      return rule.grantsExtraMove(move, state);
    });
  }

  int _noise(Move move) {
    if (config.noise == 0) return 0;
    final spread = config.noise * 2 + 1;
    return move.hashCode.abs() % spread - config.noise;
  }
}
