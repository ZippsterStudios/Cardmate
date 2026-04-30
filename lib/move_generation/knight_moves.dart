import '../game/game_state.dart';
import '../models/move.dart';
import '../models/piece.dart';
import '../models/position.dart';
import 'movement_profile.dart';
import 'piece_move_generator.dart';

class KnightMoveGenerator implements PieceMoveGenerator {
  static const _offsets = [
    Position(1, 2),
    Position(2, 1),
    Position(2, -1),
    Position(1, -2),
    Position(-1, -2),
    Position(-2, -1),
    Position(-2, 1),
    Position(-1, 2),
  ];

  @override
  List<Move> generate(
    Piece piece,
    GameState state,
    PieceMovementModifier modifier,
  ) {
    final moves = <Move>[];
    for (final offset in _offsets) {
      final target = Position(
        piece.position.x + offset.x,
        piece.position.y + offset.y,
      );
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
    return moves;
  }
}
