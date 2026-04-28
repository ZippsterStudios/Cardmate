import '../models/move.dart';
import '../move_generation/base_move_generator.dart';
import 'game_state.dart';

List<Move> generateValidMoves(GameState state) {
  var moves = generateBaseMoves(state);
  for (final rule in state.activeCard.rules) {
    moves = rule.apply(moves, state);
  }
  return moves;
}
