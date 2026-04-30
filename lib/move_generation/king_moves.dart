import '../game/game_state.dart';
import '../models/move.dart';
import '../models/piece.dart';
import '../models/position.dart';
import 'movement_profile.dart';
import 'piece_move_generator.dart';

class KingMoveGenerator implements PieceMoveGenerator {
  @override
  List<Move> generate(
    Piece piece,
    GameState state,
    PieceMovementModifier modifier,
  ) {
    final moves = <Move>[];
    for (var dx = -1; dx <= 1; dx++) {
      for (var dy = -1; dy <= 1; dy++) {
        if (dx == 0 && dy == 0) continue;

        final target = Position(piece.position.x + dx, piece.position.y + dy);
        if (!state.board.inBounds(target)) continue;

        final captured = state.board.pieceAt(target);
        if (captured == null) {
          moves.add(Move(from: piece.position, to: target, piece: piece));
        } else if (captured.isWhite != piece.isWhite) {
          moves.add(
            Move(
              from: piece.position,
              to: target,
              piece: piece,
              capturedPiece: captured,
            ),
          );
        }
      }
    }
    return moves;
  }
}
