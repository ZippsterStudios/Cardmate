import '../game/game_state.dart';
import '../models/move.dart';
import '../models/piece.dart';
import 'bishop_moves.dart';
import 'king_moves.dart';
import 'knight_moves.dart';
import 'movement_profile.dart';
import 'pawn_moves.dart';
import 'piece_move_generator.dart';
import 'queen_moves.dart';
import 'rook_moves.dart';

final Map<PieceType, PieceMoveGenerator> _generators = {
  PieceType.pawn: PawnMoveGenerator(),
  PieceType.knight: KnightMoveGenerator(),
  PieceType.bishop: BishopMoveGenerator(),
  PieceType.rook: RookMoveGenerator(),
  PieceType.queen: QueenMoveGenerator(),
  PieceType.king: KingMoveGenerator(),
};

List<Move> generateBaseMoves(
  GameState state, {
  MovementProfile profile = MovementProfile.standard,
}) {
  final moves = <Move>[];
  for (final piece in state.board.piecesForColor(state.activeColor)) {
    final modifier = profile.modifierFor(piece.type);
    final pieceMoves = _generators[piece.type]!.generate(
      piece,
      state,
      modifier,
    );
    moves.addAll(_withRemoteCaptures(pieceMoves, state, modifier));
  }
  return moves;
}

List<Move> _withRemoteCaptures(
  List<Move> moves,
  GameState state,
  PieceMovementModifier modifier,
) {
  if (modifier.remoteCaptures.isEmpty) return moves;

  final expanded = [...moves];
  for (final move in moves.where((move) => !move.isCapture)) {
    for (final pattern in modifier.remoteCaptures) {
      final capturePosition = pattern.capturePositionFor(move.to);
      final captured = state.board.pieceAt(capturePosition);
      if (captured == null || captured.isWhite == move.piece.isWhite) {
        continue;
      }
      expanded.add(
        Move(
          from: move.from,
          to: move.to,
          piece: move.piece,
          capturedPiece: captured,
          capturedPosition: capturePosition,
        ),
      );
    }
  }
  return expanded;
}
