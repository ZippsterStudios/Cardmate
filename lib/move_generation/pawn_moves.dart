import '../game/game_state.dart';
import '../models/move.dart';
import '../models/piece.dart';
import '../models/position.dart';
import 'movement_profile.dart';
import 'piece_move_generator.dart';

class PawnMoveGenerator implements PieceMoveGenerator {
  @override
  List<Move> generate(
    Piece piece,
    GameState state,
    PieceMovementModifier modifier,
  ) {
    final moves = <Move>[];
    final board = state.board;
    final direction = piece.isWhite ? 1 : -1;
    final startRank = piece.isWhite ? 1 : 6;

    final oneStep = Position(piece.position.x, piece.position.y + direction);
    if (board.inBounds(oneStep) && board.pieceAt(oneStep) == null) {
      moves.add(Move(from: piece.position, to: oneStep, piece: piece));

      final twoStep = Position(
        piece.position.x,
        piece.position.y + direction * 2,
      );
      if (piece.position.y == startRank &&
          board.inBounds(twoStep) &&
          board.pieceAt(twoStep) == null) {
        moves.add(Move(from: piece.position, to: twoStep, piece: piece));
      }
    }

    for (final dx in [-1, 1]) {
      final target = Position(
        piece.position.x + dx,
        piece.position.y + direction,
      );
      final captured = board.pieceAt(target);
      if (captured != null && captured.isWhite != piece.isWhite) {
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
