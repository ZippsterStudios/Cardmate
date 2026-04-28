import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../models/board.dart';
import '../../models/move.dart';
import '../../models/position.dart';
import '../board/game_board.dart';

class GameLayout extends StatelessWidget {
  final Widget topBar;
  final Board board;
  final Position? selected;
  final Move? lastMove;
  final List<Move> validMoves;
  final ValueChanged<Position> onSquareTap;
  final Widget leftRail;
  final Widget rightRail;
  final Widget bottomPanel;

  const GameLayout({
    super.key,
    required this.topBar,
    required this.board,
    required this.selected,
    required this.lastMove,
    required this.validMoves,
    required this.onSquareTap,
    required this.leftRail,
    required this.rightRail,
    required this.bottomPanel,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset('assets/images/ui/screen_background.jpg',
            fit: BoxFit.cover),
        const DecoratedBox(
          decoration: BoxDecoration(color: Color(0x55000000)),
        ),
        LayoutBuilder(
          builder: (context, constraints) {
            return constraints.maxWidth >= 760
                ? _wide()
                : _compact(constraints);
          },
        ),
      ],
    );
  }

  Widget _wide() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 16, 22, 18),
      child: Column(
        children: [
          SizedBox(height: 112, child: topBar),
          const SizedBox(height: 12),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(width: 116, child: leftRail),
                const SizedBox(width: 18),
                Expanded(child: _boardFrame()),
                const SizedBox(width: 18),
                SizedBox(width: 116, child: rightRail),
              ],
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(height: 268, child: bottomPanel),
        ],
      ),
    );
  }

  Widget _compact(BoxConstraints constraints) {
    const topHeight = 104.0;
    const capturedHeight = 54.0;
    const minBottomHeight = 112.0;
    const maxBottomHeight = 148.0;
    const gap = 8.0;
    const horizontalPadding = 8.0;
    const verticalPadding = 8.0;

    final contentWidth = constraints.maxWidth - horizontalPadding * 2;
    final contentHeight = constraints.maxHeight - verticalPadding * 2;
    final availableForBoard =
        contentHeight - topHeight - capturedHeight - minBottomHeight - gap * 4;
    final boardSize =
        math.min(contentWidth, math.max(260.0, availableForBoard));
    final remainingHeight =
        contentHeight - topHeight - capturedHeight - boardSize - gap * 4;
    final bottomHeight =
        math.min(maxBottomHeight, math.max(minBottomHeight, remainingHeight));

    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 12),
      child: Column(
        children: [
          SizedBox(height: 104, child: topBar),
          const SizedBox(height: gap),
          SizedBox.square(
            dimension: boardSize,
            child: _boardFrame(compact: true),
          ),
          const SizedBox(height: gap),
          SizedBox(
            height: capturedHeight,
            child: Row(children: [
              Expanded(child: leftRail),
              const SizedBox(width: 8),
              Expanded(child: rightRail),
            ]),
          ),
          const SizedBox(height: gap),
          SizedBox(height: bottomHeight, child: bottomPanel),
        ],
      ),
    );
  }

  Widget _boardFrame({bool compact = false}) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF151611), Color(0xFF3C3425), Color(0xFF11120F)],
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
              color: Color(0xCC000000), blurRadius: 28, offset: Offset(0, 18)),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(compact ? 8 : 18),
        child: GameBoard(
          board: board,
          selected: selected,
          lastMove: lastMove,
          validMoves: validMoves,
          onSquareTap: onSquareTap,
        ),
      ),
    );
  }
}
