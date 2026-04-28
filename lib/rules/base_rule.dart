import '../game/game_state.dart';
import '../models/move.dart';

abstract class Rule {
  List<Move> apply(List<Move> moves, GameState state);
}

abstract class MovementRule extends Rule {}

abstract class CaptureRule extends Rule {}

abstract class RestrictionRule extends Rule {}

abstract class ExtraMoveRule extends Rule {
  bool grantsExtraMove(Move move, GameState state);
}
