import '../models/piece.dart';
import '../rules/movement_rules.dart';
import '../rules/restriction_rules.dart';
import 'card.dart';
import 'card_factory.dart';

class MovementCards {
  static final pawnOnly = buildCard(
    name: 'Pawn Only',
    art: 'pawn_only',
    symbol: '♟',
    ruleText:
        'Only Pawns may move this turn\nIf no Pawn can move, you lose your turn',
    flavorText: 'ONE STEP AT A TIME.\nNO SHORTCUTS.',
    rules: [
      PieceTypeMovementRule({PieceType.pawn})
    ],
  );

  static final knightOnly = buildCard(
    name: 'Knight Only',
    art: 'knight_only',
    symbol: '♞',
    ruleText: 'Only Knights may move this turn',
    flavorText: 'EXPECT THE UNEXPECTED.\nNOTHING MOVES LIKE THIS.',
    rules: [
      PieceTypeMovementRule({PieceType.knight})
    ],
  );

  static final diagonalOnly = buildCard(
    name: 'Diagonal Only',
    art: 'diagonal_only',
    symbol: '♝',
    ruleText:
        'Only diagonal movement is allowed\nBishops and Queen diagonal only',
    flavorText: 'STRIKE FROM THE ANGLES.\nSEE WHAT OTHERS MISS.',
    rules: [DiagonalOnlyRule()],
  );

  static final straightOnly = buildCard(
    name: 'Straight Only',
    art: 'straight_only',
    symbol: '♜',
    ruleText:
        'Only straight-line movement is allowed\nRooks and Queen orthogonal only',
    flavorText: 'NO TRICKS.\nJUST FORCE.',
    rules: [StraightOnlyRule()],
  );

  static final royalOnly = buildCard(
    name: 'Royal Only',
    art: 'royal_only',
    symbol: '♛',
    ruleText: 'Only the King and Queen may move',
    flavorText: 'THE CROWN DECIDES.\nALL OTHERS WAIT.',
    rules: [
      PieceTypeMovementRule({PieceType.king, PieceType.queen})
    ],
  );

  static final heavyPieces = buildCard(
    name: 'Power Pieces',
    art: 'power_pieces',
    symbol: '♜♛',
    ruleText: 'Only Rooks and Queens may move',
    flavorText: 'DOMINATE THE BOARD.\nLET POWER SPEAK.',
    rules: [
      PieceTypeMovementRule({PieceType.rook, PieceType.queen})
    ],
  );

  static final lightPieces = buildCard(
    name: 'Agile Pieces',
    art: 'agile_pieces',
    symbol: '♞♝',
    ruleText: 'Only Knights and Bishops may move',
    flavorText: 'SPEED OVER STRENGTH.\nOUTPLAY, NOT OUTPOWER.',
    rules: [
      PieceTypeMovementRule({PieceType.bishop, PieceType.knight})
    ],
  );

  static final singleStep = buildCard(
    name: 'Single Step',
    art: 'single_step',
    symbol: '⬛',
    ruleText: 'All pieces may move only one square',
    flavorText: 'SLOW IT DOWN.\nEVERY STEP MATTERS.',
    rules: [SingleStepRule()],
  );

  static final noPawns = buildCard(
    name: 'No Pawns',
    art: 'no_pawns',
    symbol: '🚫♟',
    ruleText: 'Pawns may not move this turn',
    flavorText: 'THE FRONTLINE HOLDS.\nNO ADVANCE.',
    rules: [
      ExcludePieceTypesRule({PieceType.pawn})
    ],
  );

  static final noRoyals = buildCard(
    name: 'No Royals',
    art: 'no_royals',
    symbol: '🚫♛',
    ruleText: 'The King and Queen may not move',
    flavorText: 'EVEN KINGS MUST WAIT.\nTRUST YOUR ARMY.',
    rules: [
      ExcludePieceTypesRule({PieceType.king, PieceType.queen})
    ],
  );

  static final all = <Card>[
    pawnOnly,
    knightOnly,
    diagonalOnly,
    straightOnly,
    royalOnly,
    heavyPieces,
    lightPieces,
    singleStep,
    noPawns,
    noRoyals,
  ];
}
