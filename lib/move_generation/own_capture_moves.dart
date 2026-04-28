import '../game/game_state.dart';
import '../models/move.dart';
import '../models/piece.dart';
import '../models/position.dart';
import 'bishop_moves.dart';
import 'rook_moves.dart';

List<Move> generateOwnCaptureMoves(GameState state) {
  final moves = <Move>[];
  for (final piece in state.board.piecesForColor(state.activeColor)) {
    moves.addAll(_ownCapturesForPiece(piece, state));
  }
  return moves;
}

List<Move> _ownCapturesForPiece(Piece piece, GameState state) {
  switch (piece.type) {
    case PieceType.pawn:
      return _pawnOwnCaptures(piece, state);
    case PieceType.knight:
      return _jumpOwnCaptures(piece, state, _knightOffsets);
    case PieceType.bishop:
      return _slidingOwnCaptures(piece, state, BishopMoveGenerator.directions);
    case PieceType.rook:
      return _slidingOwnCaptures(piece, state, RookMoveGenerator.directions);
    case PieceType.queen:
      return _slidingOwnCaptures(piece, state, [
        ...BishopMoveGenerator.directions,
        ...RookMoveGenerator.directions,
      ]);
    case PieceType.king:
      return _jumpOwnCaptures(piece, state, _kingOffsets);
  }
}

List<Move> _pawnOwnCaptures(Piece piece, GameState state) {
  final direction = piece.isWhite ? 1 : -1;
  return [-1, 1]
      .map(
        (dx) => Position(piece.position.x + dx, piece.position.y + direction),
      )
      .where(state.board.inBounds)
      .map((target) => _ownCaptureMove(piece, state, target))
      .whereType<Move>()
      .toList();
}

List<Move> _jumpOwnCaptures(
  Piece piece,
  GameState state,
  List<Position> offsets,
) {
  return offsets
      .map(
        (offset) =>
            Position(piece.position.x + offset.x, piece.position.y + offset.y),
      )
      .where(state.board.inBounds)
      .map((target) => _ownCaptureMove(piece, state, target))
      .whereType<Move>()
      .toList();
}

List<Move> _slidingOwnCaptures(
  Piece piece,
  GameState state,
  List<Position> directions,
) {
  final moves = <Move>[];
  for (final direction in directions) {
    var target = Position(
      piece.position.x + direction.x,
      piece.position.y + direction.y,
    );
    while (state.board.inBounds(target)) {
      final occupant = state.board.pieceAt(target);
      if (occupant != null) {
        if (occupant.isWhite == piece.isWhite) {
          moves.add(
            Move(
              from: piece.position,
              to: target,
              piece: piece,
              capturedPiece: occupant,
            ),
          );
        }
        break;
      }
      target = Position(target.x + direction.x, target.y + direction.y);
    }
  }
  return moves;
}

Move? _ownCaptureMove(Piece piece, GameState state, Position target) {
  final captured = state.board.pieceAt(target);
  if (captured == null || captured.isWhite != piece.isWhite) return null;
  return Move(
    from: piece.position,
    to: target,
    piece: piece,
    capturedPiece: captured,
  );
}

const _knightOffsets = [
  Position(1, 2),
  Position(2, 1),
  Position(2, -1),
  Position(1, -2),
  Position(-1, -2),
  Position(-2, -1),
  Position(-2, 1),
  Position(-1, 2),
];

const _kingOffsets = [
  Position(-1, -1),
  Position(0, -1),
  Position(1, -1),
  Position(-1, 0),
  Position(1, 0),
  Position(-1, 1),
  Position(0, 1),
  Position(1, 1),
];
