import '../cards/card.dart';
import '../models/move.dart';
import '../models/piece.dart';
import '../models/position.dart';
import '../rules/base_rule.dart';
import 'game_state.dart';
import 'move_pipeline.dart';
import 'turn_manager.dart';

class InteractiveTurnResult {
  final Move? move;
  final bool turnEnded;
  final bool extraMoveGranted;
  final bool gameOver;

  const InteractiveTurnResult({
    this.move,
    required this.turnEnded,
    required this.extraMoveGranted,
    required this.gameOver,
  });
}

class InteractiveGameController {
  final GameState state;
  final CardDeck deck;
  List<Move> validMoves = [];
  Card? drawnCard;
  bool awaitingDraw = true;
  bool extraMoveAvailable = false;

  InteractiveGameController({required this.state, required this.deck});

  Card drawCard() {
    if (state.isGameOver) {
      throw StateError('Cannot draw after the game is over.');
    }
    final card = deck.draw();
    drawnCard = card;
    state.activeCard = card;
    validMoves = generateValidMoves(state);
    awaitingDraw = false;
    if (validMoves.isEmpty) {
      endTurn();
    }
    return card;
  }

  List<Move> movesFrom(Position position) {
    return validMoves.where((move) => move.from == position).toList();
  }

  Move? moveTo(Position from, Position to) {
    Move? fallback;
    for (final move in validMoves) {
      if (move.from != from || move.to != to) continue;
      if (move.isCapture) return move;
      fallback ??= move;
    }
    return fallback;
  }

  InteractiveTurnResult playMove(Move move) {
    if (!validMoves.contains(move)) {
      throw StateError('Move is not valid for the active card.');
    }
    state.board.applyMove(move);
    if (move.capturedPiece?.type == PieceType.king) {
      state.finishByKingCapture(
          capturedKingIsWhite: move.capturedPiece!.isWhite);
      validMoves = [];
      return InteractiveTurnResult(
        move: move,
        turnEnded: true,
        extraMoveGranted: false,
        gameOver: true,
      );
    }

    if (!extraMoveAvailable && _grantsExtraMove(move)) {
      extraMoveAvailable = true;
      validMoves = generateValidMoves(state);
      if (validMoves.isNotEmpty) {
        return InteractiveTurnResult(
          move: move,
          turnEnded: false,
          extraMoveGranted: true,
          gameOver: false,
        );
      }
    }

    endTurn();
    return InteractiveTurnResult(
      move: move,
      turnEnded: true,
      extraMoveGranted: false,
      gameOver: false,
    );
  }

  void endTurn() {
    validMoves = [];
    drawnCard = null;
    awaitingDraw = true;
    extraMoveAvailable = false;
    state.endTurn();
  }

  void promotePawn(Position position, PieceType type) {
    final pawn = state.board.pieceAt(position);
    if (pawn == null || pawn.type != PieceType.pawn) {
      throw StateError('No pawn to promote at $position.');
    }
    state.board.removePiece(position);
    state.board.placePiece(
      Piece(type: type, isWhite: pawn.isWhite, position: position),
    );
    if (!awaitingDraw && !state.isGameOver) {
      validMoves = generateValidMoves(state);
    }
  }

  bool _grantsExtraMove(Move move) {
    return state.activeCard.rules.whereType<ExtraMoveRule>().any((rule) {
      return rule.grantsExtraMove(move, state);
    });
  }
}
