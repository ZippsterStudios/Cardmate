import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../models/board.dart';
import '../../models/move.dart';
import '../../models/position.dart';
import '../styles/style_scope.dart';
import 'board_frame.dart';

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
    final style = StyleScope.of(context);
    return Stack(
      fit: StackFit.expand,
      children: [
        if (style.backgroundAsset case final asset?)
          Image.asset(asset, fit: BoxFit.cover)
        else
          ColoredBox(color: style.background),
        ColoredBox(color: style.overlay),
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
    final shortPhone = constraints.maxHeight < 720;
    final topHeight = shortPhone ? 66.0 : 70.0;
    final capturedHeight = shortPhone ? 38.0 : 42.0;
    final minBottomHeight = shortPhone ? 132.0 : 148.0;
    const gap = 6.0;
    const horizontalPadding = 8.0;
    const topPadding = 8.0;
    const bottomPadding = 12.0;

    final contentWidth = constraints.maxWidth - horizontalPadding * 2;
    final contentHeight = constraints.maxHeight - topPadding - bottomPadding;
    final availableForBoard =
        contentHeight - topHeight - capturedHeight - minBottomHeight - gap * 4;
    final boardSize = math.min(
      contentWidth,
      math.max(220.0, availableForBoard),
    );
    final remainingHeight =
        contentHeight - topHeight - capturedHeight - boardSize - gap * 3;
    final bottomHeight = math.min(
      math.max(minBottomHeight, remainingHeight),
      contentHeight * (shortPhone ? 0.34 : 0.42),
    );
    final usedHeight =
        topHeight + boardSize + capturedHeight + bottomHeight + gap * 3;
    final topOffset = math.max(0.0, (contentHeight - usedHeight) / 2);

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        horizontalPadding,
        topPadding,
        horizontalPadding,
        bottomPadding,
      ),
      child: Column(
        children: [
          SizedBox(height: topOffset),
          SizedBox(height: topHeight, child: topBar),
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
    return BoardFrame(
      compact: compact,
      board: board,
      selected: selected,
      lastMove: lastMove,
      validMoves: validMoves,
      onSquareTap: onSquareTap,
    );
  }
}
