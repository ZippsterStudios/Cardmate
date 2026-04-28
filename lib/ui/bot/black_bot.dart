import 'dart:convert';

import 'package:flutter/services.dart';

import '../../ai/encoder.dart';
import '../../ai/model.dart';
import '../../ai/move_mapper.dart';
import '../../game/game_state.dart';
import '../../models/move.dart';
import '../../rules/capture_rules.dart';

class BlackBot {
  final AiModel? _model;

  const BlackBot._(this._model);

  static const fallback = BlackBot._(null);

  static Future<BlackBot> load({
    String assetPath = 'checkpoints/full_training/iteration_20.json',
  }) async {
    try {
      final source = await rootBundle.loadString(assetPath);
      final json = jsonDecode(source) as Map<String, dynamic>;
      return BlackBot._(AiModel.fromJson(json));
    } catch (_) {
      return fallback;
    }
  }

  bool get usesTrainedModel => _model != null;

  Move chooseMove(GameState state, List<Move> validMoves) {
    if (validMoves.isEmpty) {
      throw ArgumentError('Bot cannot choose from an empty move list.');
    }

    final model = _model;
    if (model == null) return _chooseHeuristic(validMoves);

    final prediction = model.predict(encodeGameState(state));
    return validMoves.reduce((best, candidate) {
      final bestScore = prediction.policyLogits[moveToIndex(best)];
      final candidateScore = prediction.policyLogits[moveToIndex(candidate)];
      return candidateScore > bestScore ? candidate : best;
    });
  }

  Move _chooseHeuristic(List<Move> moves) {
    return moves.reduce((best, candidate) {
      return _moveScore(candidate) > _moveScore(best) ? candidate : best;
    });
  }

  int _moveScore(Move move) {
    final captured = move.capturedPiece;
    if (captured == null) return 0;
    return pieceValue(captured.type) - pieceValue(move.piece.type);
  }
}
