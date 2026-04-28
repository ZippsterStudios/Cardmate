import 'package:cardmate/cards/card_definitions.dart';
import 'package:cardmate/cards/card_draw_config.dart';
import 'package:cardmate/game/interactive_game_controller.dart';
import 'package:cardmate/game/turn_manager.dart';
import 'package:cardmate/models/move.dart';
import 'package:cardmate/models/piece.dart';
import 'package:cardmate/models/position.dart';
import 'package:test/test.dart';

import 'helpers.dart';

void main() {
  group('turn manager', () {
    test('skips turn when the active card leaves no legal moves', () {
      final state = stateWith(
        card: Cards.standardTurn,
        board: boardWith([piece(PieceType.rook, true, 0, 0)]),
      );
      final manager = TurnManager(CardDeck([Cards.knightOnly]));

      final result = manager.playTurn(state, (_, __) => null);

      expect(result.skipped, isTrue);
      expect(state.isWhiteTurn, isFalse);
      expect(state.turnNumber, 2);
    });

    test('applies selected move and advances the turn', () {
      final state = stateWith(
        board: boardWith([piece(PieceType.rook, true, 0, 0)]),
      );
      final manager = TurnManager(CardDeck([Cards.standardTurn]));

      final result = manager.playTurn(state, (_, moves) {
        return moves.firstWhere((move) => move.to.toString() == 'a8');
      });

      expect(result.movesPlayed, hasLength(1));
      expect(state.board.pieceAt(result.movesPlayed.single.to), isNotNull);
      expect(state.isWhiteTurn, isFalse);
    });

    test('weighted deck respects zero-probability cards', () {
      final deck = CardDeck.weighted(CardDrawConfig([
        CardDrawWeight(card: Cards.standardTurn, weight: 0),
        CardDrawWeight(card: Cards.pawnOnly, weight: 1),
      ]));

      final draws = List.generate(20, (_) => deck.draw().name).toSet();

      expect(draws, {Cards.pawnOnly.name});
    });

    test('card draw config rejects invalid probability sets', () {
      expect(() => CardDrawConfig([]), throwsArgumentError);
      expect(
        () => CardDrawConfig([
          CardDrawWeight(card: Cards.standardTurn, weight: -1),
        ]),
        throwsArgumentError,
      );
      expect(
        () => CardDrawConfig([
          CardDrawWeight(card: Cards.standardTurn, weight: 0),
        ]),
        throwsArgumentError,
      );
    });

    test('rejects a selected move that is not valid for the active card', () {
      final state = stateWith(
        board: boardWith([piece(PieceType.rook, true, 0, 0)]),
      );
      final manager = TurnManager(CardDeck([Cards.standardTurn]));

      expect(
        () => manager.playTurn(state, (_, moves) {
          final first = moves.first;
          return Move(
              from: first.from, to: const Position(7, 7), piece: first.piece);
        }),
        throwsStateError,
      );
    });

    test('Cold-Blooded Killer grants one extra move after capture', () {
      final state = stateWith(
        board: boardWith([
          piece(PieceType.rook, true, 0, 0),
          piece(PieceType.pawn, false, 0, 2),
        ]),
      );
      final manager = TurnManager(CardDeck([Cards.coldBloodedKiller]));

      final result = manager.playTurn(state, (_, moves) {
        return moves.firstWhere((move) => move.isCapture,
            orElse: () => moves.first);
      });

      expect(result.movesPlayed, hasLength(2));
      expect(result.movesPlayed.first.isCapture, isTrue);
    });

    test('Calculated Sacrifice grants one extra move after self-capture', () {
      final state = stateWith(
        board: boardWith([
          piece(PieceType.rook, true, 0, 0),
          piece(PieceType.pawn, true, 0, 2),
        ]),
      );
      final manager = TurnManager(CardDeck([Cards.calculatedSacrifice]));

      final result = manager.playTurn(state, (_, moves) {
        return moves.firstWhere((move) => move.isOwnCapture,
            orElse: () => moves.first);
      });

      expect(result.movesPlayed, hasLength(2));
      expect(result.movesPlayed.first.isOwnCapture, isTrue);
    });

    test('capturing a king ends the game immediately', () {
      final state = stateWith(
        board: boardWith([
          piece(PieceType.rook, true, 0, 0),
          piece(PieceType.king, false, 0, 2),
        ]),
      );
      final manager = TurnManager(CardDeck([Cards.coldBloodedKiller]));

      final result = manager.playTurn(state, (_, moves) {
        return moves
            .firstWhere((move) => move.capturedPiece?.type == PieceType.king);
      });

      expect(result.gameOver, isTrue);
      expect(result.winnerIsWhite, isTrue);
      expect(result.movesPlayed, hasLength(1));
      expect(state.isGameOver, isTrue);
      expect(state.isWhiteTurn, isTrue);
    });

    test('self-capturing your own king ends the game for the opponent', () {
      final state = stateWith(
        board: boardWith([
          piece(PieceType.rook, true, 0, 0),
          piece(PieceType.king, true, 0, 2),
        ]),
      );
      final manager = TurnManager(CardDeck([Cards.calculatedSacrifice]));

      final result = manager.playTurn(state, (_, moves) {
        return moves
            .firstWhere((move) => move.capturedPiece?.type == PieceType.king);
      });

      expect(result.gameOver, isTrue);
      expect(result.winnerIsWhite, isFalse);
      expect(result.movesPlayed, hasLength(1));
      expect(state.isGameOver, isTrue);
      expect(state.isWhiteTurn, isTrue);
    });

    test('cannot play another turn after game over', () {
      final state = stateWith(
        board: boardWith([
          piece(PieceType.rook, true, 0, 0),
          piece(PieceType.king, false, 0, 2),
        ]),
      );
      final manager = TurnManager(CardDeck([Cards.standardTurn]));

      manager.playTurn(state, (state, moves) {
        return moves
            .firstWhere((move) => move.capturedPiece?.type == PieceType.king);
      });

      expect(() => manager.playTurn(state, (_, moves) => moves.first),
          throwsStateError);
    });

    test('promotes a pawn after it reaches the final rank', () {
      final state = stateWith(
        board: boardWith([piece(PieceType.pawn, true, 0, 6)]),
      );
      final controller = InteractiveGameController(
        state: state,
        deck: CardDeck([Cards.standardTurn]),
      );

      controller.drawCard();
      final move = controller.validMoves.firstWhere((move) {
        return move.from.toString() == 'a7' && move.to.toString() == 'a8';
      });
      controller.playMove(move);
      controller.promotePawn(const Position(0, 7), PieceType.queen);

      expect(state.board.pieceAt(const Position(0, 7))?.type, PieceType.queen);
    });
  });
}
