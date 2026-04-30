import '../game/game_state.dart';
import '../models/move.dart';
import '../models/piece.dart';
import '../models/position.dart';
import 'movement_profile.dart';

List<Move> generateSlidingMoves(
  Piece piece,
  GameState state,
  List<Position> directions,
  PieceMovementModifier modifier,
) {
  final moves = <Move>[];

  for (final direction in directions) {
    var target = Position(
      piece.position.x + direction.x,
      piece.position.y + direction.y,
    );

    while (state.board.inBounds(target)) {
      final captured = state.board.pieceAt(target);
      if (captured == null) {
        moves.add(Move(from: piece.position, to: target, piece: piece));
      } else {
        if (captured.isWhite != piece.isWhite) {
          moves.add(
            Move(
              from: piece.position,
              to: target,
              piece: piece,
              capturedPiece: captured,
            ),
          );
        }
        if (!modifier.canHopOverPieces) break;
      }

      target = Position(target.x + direction.x, target.y + direction.y);
    }
  }

  return moves;
}
