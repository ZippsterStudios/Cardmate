import 'capture_card_definitions.dart';
import 'card.dart';
import 'movement_card_definitions.dart';

class Cards {
  static final standardTurn = CaptureCards.standardTurn;
  static final ruthlessFreedom = CaptureCards.ruthlessFreedom;
  static final bloodlust = CaptureCards.bloodlust;
  static final pacifist = CaptureCards.pacifist;
  static final equalTrade = CaptureCards.equalTrade;
  static final coldBloodedKiller = CaptureCards.coldBloodedKiller;
  static final calculatedSacrifice = CaptureCards.calculatedSacrifice;

  static final pawnOnly = MovementCards.pawnOnly;
  static final knightOnly = MovementCards.knightOnly;
  static final diagonalOnly = MovementCards.diagonalOnly;
  static final straightOnly = MovementCards.straightOnly;
  static final royalOnly = MovementCards.royalOnly;
  static final heavyPieces = MovementCards.heavyPieces;
  static final lightPieces = MovementCards.lightPieces;
  static final singleStep = MovementCards.singleStep;
  static final noPawns = MovementCards.noPawns;
  static final noRoyals = MovementCards.noRoyals;

  static final sampleDeck = <Card>[
    standardTurn,
    pawnOnly,
    ruthlessFreedom,
    pacifist,
    knightOnly,
    bloodlust,
    singleStep,
    coldBloodedKiller,
    calculatedSacrifice,
    equalTrade,
    diagonalOnly,
    straightOnly,
    royalOnly,
    heavyPieces,
    lightPieces,
    noPawns,
    noRoyals,
  ];
}
