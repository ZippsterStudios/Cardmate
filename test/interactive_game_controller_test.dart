import 'package:cardmate/cards/card_definitions.dart';
import 'package:cardmate/game/interactive_game_controller.dart';
import 'package:cardmate/game/turn_manager.dart';
import 'package:cardmate/models/piece.dart';
import 'package:cardmate/models/position.dart';
import 'package:test/test.dart';

import 'helpers.dart';

void main() {
  group('interactive game controller', () {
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
