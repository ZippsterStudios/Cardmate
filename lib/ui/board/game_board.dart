import 'package:flutter/material.dart';

import '../../models/board.dart';
import '../../models/move.dart';
import '../../models/position.dart';
import '../styles/style_scope.dart';
import 'animated_pieces.dart';
import 'board_coordinates.dart';
import 'board_square.dart';

class GameBoard extends StatelessWidget {
  final bool compact;
  final Board board;
  final Position? selected;
  final Move? lastMove;
  final List<Move> validMoves;
  final ValueChanged<Position> onSquareTap;

  const GameBoard({
    super.key,
    this.compact = false,
    required this.board,
    required this.selected,
    required this.lastMove,
    required this.validMoves,
    required this.onSquareTap,
  });

  @override
  Widget build(BuildContext context) {
    final style = StyleScope.of(context);
    return Center(
      child: AspectRatio(
        aspectRatio: 1,
        child: DecoratedBox(
          decoration: _trayDecoration(style),
          child: LayoutBuilder(builder: _buildBoard),
        ),
      ),
    );
  }

  Widget _buildBoard(BuildContext context, BoxConstraints constraints) {
    return Padding(
      padding: _trayPaddingFor(constraints.biggest.shortestSide),
      child: Center(
        child: AspectRatio(
          aspectRatio: 1,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: Stack(
                    children: [_squareGrid(), AnimatedPieces(board: board)]),
              ),
              BoardCoordinates(compact: compact),
            ],
          ),
        ),
      ),
    );
  }

  Widget _squareGrid() {
    final selectedPosition = selected;
    final selectedMoves = selectedPosition == null
        ? const <Move>[]
        : validMoves.where((move) => move.from == selectedPosition).toList();
    final targetCaptures = <Position, bool>{};
    for (final move in selectedMoves) {
      targetCaptures[move.to] =
          (targetCaptures[move.to] ?? false) || move.isCapture;
    }
    final selectableOrigins = selectedPosition == null
        ? validMoves.map((move) => move.from).toSet()
        : const <Position>{};
    final lastSquares = {lastMove?.from, lastMove?.to};
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 8,
      ),
      itemCount: 64,
      itemBuilder: (context, index) {
        final position = Position(index % 8, 7 - (index ~/ 8));
        return BoardSquare(
          position: position,
          piece: board.pieceAt(position),
          selected: selected == position,
          lastMove: lastSquares.contains(position),
          selectable: selectableOrigins.contains(position),
          legalTarget: targetCaptures.containsKey(position),
          legalTargetCapture: targetCaptures[position] ?? false,
          showPiece: false,
          onTap: () => onSquareTap(position),
        );
      },
    );
  }

  BoxDecoration _trayDecoration(dynamic style) {
    return BoxDecoration(
      color: style.surface,
      image: style.boardTrayAsset == null
          ? null
          : DecorationImage(
              image: AssetImage(style.boardTrayAsset),
              fit: BoxFit.cover,
              colorFilter: const ColorFilter.mode(
                Color(0x22000000),
                BlendMode.srcATop,
              ),
            ),
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.22),
          blurRadius: 28,
          offset: const Offset(0, 14),
        ),
      ],
    );
  }

  EdgeInsets _trayPaddingFor(double size) {
    final scale = (size / 520).clamp(0.52, 1.0).toDouble();
    if (compact) {
      return EdgeInsets.fromLTRB(
        27 * scale,
        24 * scale,
        22 * scale,
        30 * scale,
      );
    }
    return EdgeInsets.fromLTRB(42 * scale, 36 * scale, 30 * scale, 48 * scale);
  }
}
