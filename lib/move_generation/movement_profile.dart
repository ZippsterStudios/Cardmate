import '../models/piece.dart';
import '../models/position.dart';

class MovementProfile {
  final PieceMovementModifier allPieces;
  final Map<PieceType, PieceMovementModifier> pieces;

  const MovementProfile({
    this.allPieces = PieceMovementModifier.none,
    this.pieces = const {},
  });

  static const standard = MovementProfile();

  PieceMovementModifier modifierFor(PieceType type) {
    return allPieces.merge(pieces[type] ?? PieceMovementModifier.none);
  }

  MovementProfile copyWith({
    PieceMovementModifier? allPieces,
    Map<PieceType, PieceMovementModifier>? pieces,
  }) {
    return MovementProfile(
      allPieces: allPieces ?? this.allPieces,
      pieces: pieces ?? this.pieces,
    );
  }
}

class PieceMovementModifier {
  final bool canHopOverPieces;
  final List<RemoteCapturePattern> remoteCaptures;

  const PieceMovementModifier({
    this.canHopOverPieces = false,
    this.remoteCaptures = const [],
  });

  static const none = PieceMovementModifier();

  PieceMovementModifier merge(PieceMovementModifier other) {
    return PieceMovementModifier(
      canHopOverPieces: canHopOverPieces || other.canHopOverPieces,
      remoteCaptures: [...remoteCaptures, ...other.remoteCaptures],
    );
  }
}

class RemoteCapturePattern {
  final Position offsetFromLanding;

  const RemoteCapturePattern({required this.offsetFromLanding});

  Position capturePositionFor(Position landing) {
    return Position(
      landing.x + offsetFromLanding.x,
      landing.y + offsetFromLanding.y,
    );
  }
}
