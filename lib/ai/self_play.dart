import 'dart:math';

import '../cards/card.dart';
import '../cards/card_draw_config.dart';
import '../cards/card_definitions.dart';
import '../game/game_state.dart';
import '../game/turn_manager.dart';
import '../models/board.dart';
import '../models/move.dart';
import '../rules/capture_rules.dart';
import 'encoder.dart';
import 'model.dart';
import 'model_types.dart';
import 'move_mapper.dart';
import 'tensor.dart';

class SelfPlayConfig {
  final CardDrawConfig cardDrawConfig;
  final int maxTurns;
  final double temperature;
  final int seed;

  SelfPlayConfig({
    required List<Card> cards,
    this.maxTurns = 160,
    this.temperature = 1.0,
    this.seed = 1,
  }) : cardDrawConfig = CardDrawConfig.uniform(cards);

  const SelfPlayConfig.weighted({
    required this.cardDrawConfig,
    this.maxTurns = 160,
    this.temperature = 1.0,
    this.seed = 1,
  });
}

class SelfPlayDecision {
  final List<double> encodedState;
  final List<double> policyTarget;
  final int moveIndex;
  final List<int> legalMoveIndexes;
  final bool playerIsWhite;

  const SelfPlayDecision({
    required this.encodedState,
    required this.policyTarget,
    required this.moveIndex,
    required this.legalMoveIndexes,
    required this.playerIsWhite,
  });
}

class SelfPlayGame {
  final List<SelfPlayDecision> decisions;
  final bool? winnerIsWhite;

  const SelfPlayGame({required this.decisions, required this.winnerIsWhite});
}

SelfPlayGame selfPlay(AiModel model, SelfPlayConfig config) {
  final random = Random(config.seed);
  final state = GameState(
    board: Board.standard(),
    isWhiteTurn: true,
    turnNumber: 1,
    activeCard: Cards.standardTurn,
  );
  final manager =
      TurnManager(CardDeck.weighted(config.cardDrawConfig, random: random));
  final decisions = <SelfPlayDecision>[];

  while (!state.isGameOver && state.turnNumber <= config.maxTurns) {
    manager.playTurn(state, (currentState, validMoves) {
      final selected =
          _selectMove(model, currentState, validMoves, config, random);
      final moveIndex = moveToIndex(selected);
      decisions.add(SelfPlayDecision(
        encodedState: encodeGameState(currentState).values,
        policyTarget: oneHotMovePolicy(moveIndex),
        moveIndex: moveIndex,
        legalMoveIndexes: validMoves.map(moveToIndex).toList(),
        playerIsWhite: currentState.isWhiteTurn,
      ));
      return selected;
    });
  }

  final winner =
      state.isGameOver ? state.winnerIsWhite : _materialWinner(state.board);
  return SelfPlayGame(decisions: decisions, winnerIsWhite: winner);
}

List<TrainingExample> examplesFromGames(List<SelfPlayGame> games) {
  final examples = <TrainingExample>[];
  for (final game in games) {
    for (final decision in game.decisions) {
      final outcome =
          _outcomeForPlayer(game.winnerIsWhite, decision.playerIsWhite);
      examples.add(TrainingExample(
        state: Tensor(decision.encodedState),
        policyTarget: decision.policyTarget,
        valueTarget: outcome,
        policyWeight: outcome,
      ));
    }
  }
  return examples;
}

Move _selectMove(
  AiModel model,
  GameState state,
  List<Move> validMoves,
  SelfPlayConfig config,
  Random random,
) {
  final input = encodeGameState(state);
  final prediction = model.predict(input);
  final probabilities = maskedMoveProbabilities(
    prediction.policyLogits,
    validMoves,
    config.temperature,
  );
  return sampleMove(validMoves, probabilities, random);
}

bool? _materialWinner(Board board) {
  var white = 0;
  var black = 0;
  for (final row in board.grid) {
    for (final piece in row) {
      if (piece == null) continue;
      final value = pieceValue(piece.type);
      piece.isWhite ? white += value : black += value;
    }
  }
  if (white == black) return null;
  return white > black;
}

double _outcomeForPlayer(bool? winnerIsWhite, bool playerIsWhite) {
  if (winnerIsWhite == null) return 0;
  return winnerIsWhite == playerIsWhite ? 1 : -1;
}
