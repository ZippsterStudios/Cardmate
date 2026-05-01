import 'dart:convert';
import 'dart:io';
import 'dart:math';

import '../../cards/card_draw_config.dart';
import '../../game/game_state.dart';
import '../../game/move_pipeline.dart';
import '../../game/turn_manager.dart';
import '../../models/board.dart';
import '../../models/move.dart';
import '../../models/piece.dart';
import '../../rules/base_rule.dart';
import '../curriculum.dart';
import '../encoder.dart';
import '../move_mapper.dart';
import 'engine_teacher.dart';

class TeacherExportConfig {
  final CurriculumPhase phase;
  final int games;
  final int maxTurns;
  final int seed;
  final int reportEvery;

  const TeacherExportConfig({
    required this.phase,
    required this.games,
    required this.maxTurns,
    required this.seed,
    required this.reportEvery,
  });
}

Future<void> writeTeacherGames(
  TeacherExportConfig config,
  EngineTeacher teacher,
  IOSink sink,
) async {
  final cards = cardsForPhase(config.phase);
  var examples = 0;
  for (var game = 0; game < config.games; game++) {
    final state = GameState(
      board: Board.standard(),
      isWhiteTurn: true,
      turnNumber: 1,
      activeCard: cards.first,
    );
    final deck = CardDeck.weighted(
      CardDrawConfig.uniform(cards),
      random: Random(config.seed + game),
    );
    while (!state.isGameOver && state.turnNumber <= config.maxTurns) {
      state.activeCard = deck.draw();
      examples += await _writeTurnExamples(state, teacher, sink);
    }
    if ((game + 1) % config.reportEvery == 0) {
      stdout.writeln('games=${game + 1} examples=$examples');
    }
  }
}

Future<int> _writeTurnExamples(
  GameState state,
  EngineTeacher teacher,
  IOSink sink,
) async {
  var examples = 0;
  var extraMoveUsed = false;
  while (!state.isGameOver) {
    final moves = generateValidMoves(state);
    if (moves.isEmpty) {
      state.endTurn();
      return examples;
    }
    final taught = await teacher.choose(state, moves);
    sink.writeln(jsonEncode(_example(state, moves, taught)));
    examples++;
    state.board.applyMove(taught.move);
    if (taught.move.capturedPiece?.type == PieceType.king) {
      state.finishByKingCapture(
        capturedKingIsWhite: taught.move.capturedPiece!.isWhite,
      );
      return examples;
    }
    if (extraMoveUsed || !_grantsExtraMove(state, taught.move)) {
      state.endTurn();
      return examples;
    }
    extraMoveUsed = true;
  }
  return examples;
}

bool _grantsExtraMove(GameState state, Move move) {
  return state.activeCard.rules.whereType<ExtraMoveRule>().any((rule) {
    return rule.grantsExtraMove(move, state);
  });
}

Map<String, Object> _example(
  GameState state,
  List<Move> moves,
  TeacherMove taught,
) {
  return {
    'state': encodeGameState(state).values,
    'move_index': moveToIndex(taught.move),
    'legal_moves': moves.map(moveToIndex).toList(),
    'value_target': taught.valueTarget,
  };
}
