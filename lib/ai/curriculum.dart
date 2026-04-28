import '../cards/card.dart';
import '../cards/card_definitions.dart';

enum CurriculumPhase { standard, simple, capture, movement, full }

List<Card> cardsForPhase(CurriculumPhase phase) {
  switch (phase) {
    case CurriculumPhase.standard:
      return [Cards.standardTurn];
    case CurriculumPhase.simple:
      return [Cards.standardTurn, Cards.ruthlessFreedom, Cards.pacifist];
    case CurriculumPhase.capture:
      return [
        Cards.standardTurn,
        Cards.ruthlessFreedom,
        Cards.pacifist,
        Cards.bloodlust,
        Cards.equalTrade,
      ];
    case CurriculumPhase.movement:
      return [
        ...cardsForPhase(CurriculumPhase.capture),
        Cards.pawnOnly,
        Cards.knightOnly,
        Cards.singleStep,
      ];
    case CurriculumPhase.full:
      return Cards.sampleDeck;
  }
}
