import '../game/game_state.dart';
import '../models/move.dart';
import '../models/piece.dart';
import '../models/position.dart';
import 'movement_profile.dart';
import 'piece_move_generator.dart';
import 'sliding_piece_moves.dart';

class BishopMoveGenerator implements PieceMoveGenerator {
  static const directions = [
    Position(1, 1),
    Position(1, -1),
    Position(-1, 1),
    Position(-1, -1),
  ];

  @override
  List<Move> generate(
    Piece piece,
    GameState state,
    PieceMovementModifier modifier,
  ) {
    return generateSlidingMoves(piece, state, directions, modifier);
  }
}
