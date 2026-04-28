import '../game/game_state.dart';
import '../models/move.dart';
import '../models/piece.dart';

abstract class PieceMoveGenerator {
  List<Move> generate(Piece piece, GameState state);
}
