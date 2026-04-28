import '../rules/capture_rules.dart';
import 'card.dart';
import 'card_factory.dart';

class CaptureCards {
  static final standardTurn = buildCard(
    name: 'Standard Turn',
    art: 'standard_turn',
    ruleText: 'Move one piece using standard movement\nCaptures are optional',
    flavorText: 'PLAY THE BOARD.\nMASTER THE BASICS.',
    rules: [],
  );

  static final ruthlessFreedom = buildCard(
    name: 'Ruthless Freedom',
    art: 'ruthless_freedom',
    symbol: '⚔',
    ruleText:
        'You may capture any piece, including your own\nCaptures are optional',
    flavorText: 'VICTORY DEMANDS BLOOD.\nHESITATION BRINGS DEFEAT.',
    rules: [RuthlessFreedomRule()],
  );

  static final bloodlust = buildCard(
    name: 'Bloodlust',
    art: 'bloodlust',
    symbol: '◆',
    ruleText: 'If any capture exists,\nonly capture moves are allowed',
    flavorText: 'THE BOARD HUNGERS.\nFEED IT FIRST.',
    rules: [BloodlustRule()],
  );

  static final pacifist = buildCard(
    name: 'Pacifist',
    art: 'pacifist',
    symbol: '◇',
    ruleText: 'No captures may be made this turn',
    flavorText: 'STAY YOUR HAND.\nCONTROL WITHOUT BLOOD.',
    rules: [PacifistRule()],
  );

  static final equalTrade = buildCard(
    name: 'Equal Trade',
    art: 'equal_trade',
    symbol: '⚖',
    ruleText: 'Only captures with matching piece values are allowed',
    flavorText: 'PAY IN KIND.\nBALANCE THE DEBT.',
    rules: [EqualTradeRule()],
  );

  static final coldBloodedKiller = buildCard(
    name: 'Cold-Blooded Killer',
    art: 'cold_blooded_killer',
    symbol: '☠',
    ruleText: 'If you capture a piece,\ngain one extra move',
    flavorText: 'STRIKE CLEAN.\nTHEN STRIKE AGAIN.',
    rules: [ColdBloodedKillerRule()],
  );

  static final calculatedSacrifice = buildCard(
    name: 'Calculated Sacrifice',
    art: 'calculated_sacrifice',
    symbol: '♟',
    ruleText: 'If you capture your own piece,\ngain one extra move',
    flavorText: 'LOSE A PIECE.\nWIN THE MOMENT.',
    rules: [RuthlessFreedomRule(), CalculatedSacrificeRule()],
  );

  static final all = <Card>[
    standardTurn,
    ruthlessFreedom,
    bloodlust,
    pacifist,
    equalTrade,
    coldBloodedKiller,
    calculatedSacrifice,
  ];
}
