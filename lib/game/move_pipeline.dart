import '../models/move.dart';
import '../move_generation/base_move_generator.dart';
import '../move_generation/movement_profile.dart';
import '../rules/base_rule.dart';
import 'game_state.dart';

List<Move> generateValidMoves(GameState state) {
  final profile = _movementProfileFor(state);
  var moves = generateBaseMoves(state, profile: profile);
  for (final rule in state.activeCard.rules) {
    moves = rule.apply(moves, state);
  }
  return moves;
}

MovementProfile _movementProfileFor(GameState state) {
  var profile = MovementProfile.standard;
  for (final rule in state.activeCard.rules.whereType<MovementModifierRule>()) {
    profile = rule.applyMovementProfile(profile, state);
  }
  return profile;
}
