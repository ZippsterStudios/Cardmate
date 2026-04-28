import '../cards/card.dart';
import '../cards/card_definitions.dart';
import '../game/game_state.dart';
import 'tensor.dart';

enum CardType {
  standard,
  ruthlessFreedom,
  bloodlust,
  pacifist,
  equalTrade,
  coldBloodedKiller,
  calculatedSacrifice,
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
}

const boardFeatureCount = 8 * 8 * 12;
const cardFeatureCount = 17;
const turnFeatureCount = 1;
const encodedGameStateSize =
    boardFeatureCount + cardFeatureCount + turnFeatureCount;

Tensor encodeGameState(GameState state) {
  final values = List<double>.filled(encodedGameStateSize, 0);

  for (final row in state.board.grid) {
    for (final piece in row) {
      if (piece == null) continue;
      final squareIndex = piece.position.y * 8 + piece.position.x;
      final pieceOffset = (piece.isWhite ? 0 : 6) + piece.type.index;
      values[squareIndex * 12 + pieceOffset] = 1;
    }
  }

  final cardOffset = boardFeatureCount + cardTypeFor(state.activeCard).index;
  values[cardOffset] = 1;

  values[boardFeatureCount + cardFeatureCount] = state.isWhiteTurn ? 1 : 0;
  return Tensor(values);
}

CardType cardTypeFor(Card card) {
  if (card.name == Cards.standardTurn.name) return CardType.standard;
  if (card.name == Cards.ruthlessFreedom.name) return CardType.ruthlessFreedom;
  if (card.name == Cards.bloodlust.name) return CardType.bloodlust;
  if (card.name == Cards.pacifist.name) return CardType.pacifist;
  if (card.name == Cards.equalTrade.name) return CardType.equalTrade;
  if (card.name == Cards.coldBloodedKiller.name) {
    return CardType.coldBloodedKiller;
  }
  if (card.name == Cards.calculatedSacrifice.name) {
    return CardType.calculatedSacrifice;
  }
  if (card.name == Cards.pawnOnly.name) return CardType.pawnOnly;
  if (card.name == Cards.knightOnly.name) return CardType.knightOnly;
  if (card.name == Cards.diagonalOnly.name) return CardType.diagonalOnly;
  if (card.name == Cards.straightOnly.name) return CardType.straightOnly;
  if (card.name == Cards.royalOnly.name) return CardType.royalOnly;
  if (card.name == Cards.heavyPieces.name) return CardType.heavyPieces;
  if (card.name == Cards.lightPieces.name) return CardType.lightPieces;
  if (card.name == Cards.singleStep.name) return CardType.singleStep;
  if (card.name == Cards.noPawns.name) return CardType.noPawns;
  if (card.name == Cards.noRoyals.name) return CardType.noRoyals;
  throw ArgumentError('Unknown card: ${card.name}');
}
