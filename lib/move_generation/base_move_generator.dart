import '../game/game_state.dart';
import '../models/move.dart';
import '../models/piece.dart';
import 'bishop_moves.dart';
import 'king_moves.dart';
import 'knight_moves.dart';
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

List<Move> generateBaseMoves(GameState state) {
  final moves = <Move>[];
  for (final piece in state.board.piecesForColor(state.activeColor)) {
    moves.addAll(_generators[piece.type]!.generate(piece, state));
  }
  return moves;
}
