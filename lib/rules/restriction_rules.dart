import '../game/game_state.dart';
import '../models/move.dart';
import '../models/piece.dart';
import 'base_rule.dart';

class ExcludePieceTypesRule extends RestrictionRule {
  final Set<PieceType> excludedTypes;

  ExcludePieceTypesRule(this.excludedTypes);

  @override
  List<Move> apply(List<Move> moves, GameState state) {
    return moves
        .where((move) => !excludedTypes.contains(move.piece.type))
        .toList();
  }
}
