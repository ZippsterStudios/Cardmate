import 'piece.dart';
import 'position.dart';
import 'move.dart';

class Board {
  final List<List<Piece?>> grid;

  Board(this.grid) {
    if (grid.length != 8 || grid.any((row) => row.length != 8)) {
      throw ArgumentError('Board grid must be 8x8.');
    }
  }

  factory Board.empty() {
    return Board(List.generate(8, (_) => List<Piece?>.filled(8, null)));
  }

  factory Board.standard() {
    final board = Board.empty();
    for (var x = 0; x < 8; x++) {
      board.placePiece(
        Piece(type: PieceType.pawn, isWhite: true, position: Position(x, 1)),
      );
      board.placePiece(
        Piece(type: PieceType.pawn, isWhite: false, position: Position(x, 6)),
      );
    }

    const backRank = [
      PieceType.rook,
      PieceType.knight,
      PieceType.bishop,
      PieceType.queen,
      PieceType.king,
      PieceType.bishop,
      PieceType.knight,
      PieceType.rook,
    ];

    for (var x = 0; x < 8; x++) {
      board.placePiece(
        Piece(type: backRank[x], isWhite: true, position: Position(x, 0)),
      );
      board.placePiece(
        Piece(type: backRank[x], isWhite: false, position: Position(x, 7)),
      );
    }

    return board;
  }

  bool inBounds(Position position) => position.isValid;

  Piece? pieceAt(Position position) {
    if (!inBounds(position)) return null;
    return grid[position.y][position.x];
  }

  void placePiece(Piece piece) {
    if (!inBounds(piece.position)) {
      throw ArgumentError('Cannot place piece outside the board.');
    }
    grid[piece.position.y][piece.position.x] = piece;
  }

  void removePiece(Position position) {
    if (inBounds(position)) {
      grid[position.y][position.x] = null;
    }
  }

  void applyMove(Move move) {
    final movingPiece = pieceAt(move.from);
    if (movingPiece == null) {
      throw StateError('No piece at ${move.from}.');
    }

    removePiece(move.from);
    removePiece(move.capturedPosition ?? move.to);
    movingPiece.position = move.to;
    placePiece(movingPiece);
  }

  Iterable<Piece> piecesForColor(bool isWhite) sync* {
    for (final row in grid) {
      for (final piece in row) {
        if (piece != null && piece.isWhite == isWhite) {
          yield piece;
        }
      }
    }
  }
}
