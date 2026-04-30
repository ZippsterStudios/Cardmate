import '../game/game_state.dart';
import '../models/move.dart';
import '../models/piece.dart';
import 'movement_profile.dart';

abstract class PieceMoveGenerator {
  List<Move> generate(
    Piece piece,
    GameState state,
    PieceMovementModifier modifier,
  );
}
