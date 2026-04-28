import 'package:cardmate/cards/card_definitions.dart';
import 'package:cardmate/game/game_state.dart';
import 'package:cardmate/game/turn_manager.dart';
import 'package:cardmate/models/board.dart';

void main() {
  final state = GameState(
    board: Board.standard(),
    isWhiteTurn: true,
    turnNumber: 1,
    activeCard: Cards.standardTurn,
  );

  final manager = TurnManager(CardDeck(Cards.sampleDeck));

  for (var i = 0; i < 12; i++) {
    final color = state.isWhiteTurn ? 'White' : 'Black';
    final result = manager.playTurn(state, (_, moves) => moves.first);

    if (result.skipped) {
      print(
        'Turn ${state.turnNumber - 1}: $color drew ${result.card} and skipped.',
      );
      continue;
    }

    final moves = result.movesPlayed.map((move) => move.toString()).join(', ');
    print('Turn ${state.turnNumber - 1}: $color drew ${result.card}: $moves');

    if (result.gameOver) {
      final winner = result.winnerIsWhite == true ? 'White' : 'Black';
      print('$winner wins by king capture.');
      break;
    }
  }
}
