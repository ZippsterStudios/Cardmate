import 'package:flutter/material.dart';

import '../../models/board.dart';
import '../../models/move.dart';
import '../../models/position.dart';
import '../board/game_board.dart';

class BoardFrame extends StatelessWidget {
  final bool compact;
  final Board board;
  final Position? selected;
  final Move? lastMove;
  final List<Move> validMoves;
  final ValueChanged<Position> onSquareTap;

  const BoardFrame({
    super.key,
    required this.compact,
    required this.board,
    required this.selected,
    required this.lastMove,
    required this.validMoves,
    required this.onSquareTap,
  });

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: _decoration(),
      child: Padding(
        padding: EdgeInsets.all(compact ? 7 : 18),
        child: GameBoard(
          compact: compact,
          board: board,
          selected: selected,
          lastMove: lastMove,
          validMoves: validMoves,
          onSquareTap: onSquareTap,
        ),
      ),
    );
  }

  BoxDecoration _decoration() {
    return BoxDecoration(
      gradient: const LinearGradient(
        colors: [Color(0xFF12130F), Color(0xFF2D281E), Color(0xFF0F100D)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(compact ? 14 : 18),
      border: Border.all(
        color: const Color(0xFFD6A84B),
        width: compact ? 1.5 : 2,
      ),
      boxShadow: const [
        BoxShadow(
            color: Color(0xBB000000), blurRadius: 24, offset: Offset(0, 14)),
      ],
    );
  }
}
