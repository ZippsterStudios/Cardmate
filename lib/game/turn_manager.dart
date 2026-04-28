import 'dart:math';

import '../cards/card.dart';
import '../cards/card_draw_config.dart';
import '../models/move.dart';
import '../models/piece.dart';
import '../rules/base_rule.dart';
import 'game_state.dart';
import 'move_pipeline.dart';

typedef MoveSelector = Move? Function(GameState state, List<Move> moves);

class TurnResult {
  final Card card;
  final List<Move> movesPlayed;
  final bool skipped;
  final bool gameOver;
  final bool? winnerIsWhite;

  const TurnResult({
    required this.card,
    required this.movesPlayed,
    required this.skipped,
    this.gameOver = false,
    this.winnerIsWhite,
  });
}

class CardDeck {
  final List<Card> _cards;
  final CardDrawConfig? _drawConfig;
  final Random? _random;
  int _nextIndex = 0;

  CardDeck(List<Card> cards)
      : _cards = List.unmodifiable(cards),
        _drawConfig = null,
        _random = null {
    if (_cards.isEmpty) {
      throw ArgumentError('Deck must contain at least one card.');
    }
  }

  CardDeck.weighted(CardDrawConfig config, {Random? random})
      : _cards = const [],
        _drawConfig = config,
        _random = random ?? Random();

  Card draw() {
    final drawConfig = _drawConfig;
    if (drawConfig != null) {
      return drawConfig.draw(_random!);
    }

    final card = _cards[_nextIndex % _cards.length];
    _nextIndex++;
    return card;
  }
}

class TurnManager {
  final CardDeck deck;

  TurnManager(this.deck);

  TurnResult playTurn(GameState state, MoveSelector selectMove) {
    if (state.isGameOver) {
      throw StateError('Cannot play a turn after the game is over.');
    }

    final card = deck.draw();
    state.activeCard = card;

    final movesPlayed = <Move>[];
    var validMoves = generateValidMoves(state);
    if (validMoves.isEmpty) {
      state.endTurn();
      return TurnResult(card: card, movesPlayed: movesPlayed, skipped: true);
    }

    final selectedMove = selectMove(state, validMoves);
    if (selectedMove == null) {
      throw StateError('A move must be selected when valid moves exist.');
    }
    if (!validMoves.contains(selectedMove)) {
      throw StateError('Selected move is not valid for the active card.');
    }
    if (_applySelectedMove(state, selectedMove, movesPlayed)) {
      return _gameOverResult(card, movesPlayed, state);
    }

    if (_grantsExtraMove(card, selectedMove, state)) {
      validMoves = generateValidMoves(state);
      if (validMoves.isNotEmpty) {
        final extraMove = selectMove(state, validMoves);
        if (extraMove != null) {
          if (!validMoves.contains(extraMove)) {
            throw StateError(
                'Selected extra move is not valid for the active card.');
          }
          if (_applySelectedMove(state, extraMove, movesPlayed)) {
            return _gameOverResult(card, movesPlayed, state);
          }
        }
      }
    }

    state.endTurn();
    return TurnResult(card: card, movesPlayed: movesPlayed, skipped: false);
  }

  bool _applySelectedMove(GameState state, Move move, List<Move> movesPlayed) {
    state.board.applyMove(move);
    movesPlayed.add(move);
    if (move.capturedPiece?.type == PieceType.king) {
      state.finishByKingCapture(
          capturedKingIsWhite: move.capturedPiece!.isWhite);
      return true;
    }
    return false;
  }

  bool _grantsExtraMove(Card card, Move move, GameState state) {
    return card.rules.whereType<ExtraMoveRule>().any((rule) {
      return rule.grantsExtraMove(move, state);
    });
  }

  TurnResult _gameOverResult(
    Card card,
    List<Move> movesPlayed,
    GameState state,
  ) {
    return TurnResult(
      card: card,
      movesPlayed: movesPlayed,
      skipped: false,
      gameOver: true,
      winnerIsWhite: state.winnerIsWhite,
    );
  }
}
