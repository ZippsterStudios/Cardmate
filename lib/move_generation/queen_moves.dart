import '../game/game_state.dart';
import '../models/move.dart';
import '../models/piece.dart';
import 'bishop_moves.dart';
import 'piece_move_generator.dart';
import 'rook_moves.dart';
import 'sliding_piece_moves.dart';

class QueenMoveGenerator implements PieceMoveGenerator {
  @override
  List<Move> generate(Piece piece, GameState state) {
    return generateSlidingMoves(piece, state, [
      ...BishopMoveGenerator.directions,
      ...RookMoveGenerator.directions,
    ]);
  }
}
