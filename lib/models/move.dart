import 'piece.dart';
import 'position.dart';

class Move {
  final Position from;
  final Position to;
  final Piece piece;
  final Piece? capturedPiece;
  final Position? _capturedPosition;

  const Move({
    required this.from,
    required this.to,
    required this.piece,
    this.capturedPiece,
    Position? capturedPosition,
  }) : _capturedPosition = capturedPosition;

  Position? get capturedPosition {
    if (capturedPiece == null) return null;
    return _capturedPosition ?? to;
  }

  bool get isCapture => capturedPiece != null;

  bool get isOwnCapture {
    final captured = capturedPiece;
    return captured != null && captured.isWhite == piece.isWhite;
  }

  int get deltaX => (to.x - from.x).abs();
  int get deltaY => (to.y - from.y).abs();
  int get maxDistance => deltaX > deltaY ? deltaX : deltaY;

  @override
  String toString() {
    if (capturedPiece == null) {
      return '$piece $from-$to';
    }
    final captureAt = capturedPosition;
    if (captureAt != null && captureAt != to) {
      return '$piece $from-$to x $capturedPiece $captureAt';
    }
    return '$piece $from x $capturedPiece $to';
  }

  @override
  bool operator ==(Object other) {
    return other is Move &&
        other.from == from &&
        other.to == to &&
        identical(other.piece, piece) &&
        identical(other.capturedPiece, capturedPiece) &&
        other.capturedPosition == capturedPosition;
  }

  @override
  int get hashCode => Object.hash(
        from,
        to,
        identityHashCode(piece),
        capturedPiece == null ? null : identityHashCode(capturedPiece!),
        capturedPosition,
      );
}
