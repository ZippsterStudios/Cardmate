import 'package:flutter/material.dart';

import '../../models/board.dart';
import '../../models/move.dart';
import '../../models/position.dart';
import '../board/game_board.dart';
import '../styles/style_scope.dart';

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
    final style = StyleScope.of(context);
    return DecoratedBox(
      decoration: _decoration(style),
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

  BoxDecoration _decoration(dynamic style) {
    return BoxDecoration(
      gradient: LinearGradient(
        colors: [
          style.surface,
          Color.lerp(style.surface, style.primary, 0.12)!,
          style.surface,
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(compact ? 14 : 18),
      border: Border.all(
        color: style.panelBorder,
        width: compact ? 1.5 : 2,
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.22),
          blurRadius: 24,
          offset: const Offset(0, 14),
        ),
      ],
    );
  }
}
