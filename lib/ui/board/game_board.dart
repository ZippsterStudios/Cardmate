import 'package:flutter/material.dart';

import '../../models/board.dart';
import '../../models/move.dart';
import '../../models/piece.dart';
import '../../models/position.dart';
import 'board_square.dart';

class GameBoard extends StatelessWidget {
  final Board board;
  final Position? selected;
  final Move? lastMove;
  final List<Move> validMoves;
  final ValueChanged<Position> onSquareTap;

  const GameBoard({
    super.key,
    required this.board,
    required this.selected,
    required this.lastMove,
    required this.validMoves,
    required this.onSquareTap,
  });

  @override
  Widget build(BuildContext context) {
    final legalTargets = validMoves.map((move) => move.to).toSet();
    final lastSquares = {lastMove?.from, lastMove?.to};
    return Center(
      child: AspectRatio(
        aspectRatio: 1,
        child: DecoratedBox(
          decoration: BoxDecoration(
            image: const DecorationImage(
              image: AssetImage('assets/images/ui/board_tray.jpg'),
              fit: BoxFit.cover,
            ),
            borderRadius: BorderRadius.circular(12),
            boxShadow: const [
              BoxShadow(
                color: Color(0x99000000),
                blurRadius: 34,
                offset: Offset(0, 18),
              ),
            ],
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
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
                            children: [
                              GridView.builder(
                                physics: const NeverScrollableScrollPhysics(),
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 8,
                                ),
                                itemCount: 64,
                                itemBuilder: (context, index) {
                                  final x = index % 8;
                                  final y = 7 - (index ~/ 8);
                                  final position = Position(x, y);
                                  return BoardSquare(
                                    position: position,
                                    piece: board.pieceAt(position),
                                    selected: selected == position,
                                    lastMove: lastSquares.contains(position),
                                    legalTarget:
                                        legalTargets.contains(position),
                                    showPiece: false,
                                    onTap: () => onSquareTap(position),
                                  );
                                },
                              ),
                              _AnimatedPieces(board: board),
                            ],
                          ),
                        ),
                        const _BoardCoordinates(),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  EdgeInsets _trayPaddingFor(double size) {
    final scale = (size / 520).clamp(0.52, 1.0).toDouble();
    return EdgeInsets.fromLTRB(
      42 * scale,
      36 * scale,
      30 * scale,
      48 * scale,
    );
  }
}

class _AnimatedPieces extends StatelessWidget {
  final Board board;

  const _AnimatedPieces({required this.board});

  @override
  Widget build(BuildContext context) {
    final pieces = board.grid.expand((row) => row).whereType<Piece>();
    return IgnorePointer(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final cell = constraints.maxWidth / 8;
          return Stack(
            children: [
              for (final piece in pieces)
                AnimatedPositioned(
                  key: ValueKey(piece),
                  duration: const Duration(milliseconds: 280),
                  curve: Curves.easeOutCubic,
                  left: piece.position.x * cell,
                  top: (7 - piece.position.y) * cell,
                  width: cell,
                  height: cell,
                  child: PieceGlyph(piece: piece),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _BoardCoordinates extends StatelessWidget {
  const _BoardCoordinates();

  @override
  Widget build(BuildContext context) {
    const style = TextStyle(
      color: Color(0xFFD6A84B),
      fontWeight: FontWeight.w800,
      fontSize: 14,
    );
    return IgnorePointer(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final cell = constraints.maxHeight / 8;
          return Stack(
            clipBehavior: Clip.none,
            children: [
              for (var rank = 0; rank < 8; rank++)
                Positioned(
                  left: -20,
                  top: (7 - rank) * cell + cell / 2 - 10,
                  height: 20,
                  child: Text('${rank + 1}', style: style),
                ),
              Positioned(
                left: 0,
                right: 0,
                bottom: -24,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: const [
                    _FileLabel('A', style: style),
                    _FileLabel('B', style: style),
                    _FileLabel('C', style: style),
                    _FileLabel('D', style: style),
                    _FileLabel('E', style: style),
                    _FileLabel('F', style: style),
                    _FileLabel('G', style: style),
                    _FileLabel('H', style: style),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _FileLabel extends StatelessWidget {
  final String label;
  final TextStyle style;

  const _FileLabel(this.label, {required this.style});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(label, style: style),
      ),
    );
  }
}
