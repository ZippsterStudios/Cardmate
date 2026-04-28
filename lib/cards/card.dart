import '../rules/base_rule.dart';

class Card {
  final String name;
  final List<Rule> rules;
  final String symbol;
  final String ruleText;
  final String flavorText;
  final String artAsset;

  const Card({
    required this.name,
    required this.rules,
    this.symbol = '✦',
    this.ruleText = '',
    this.flavorText = '',
    this.artAsset = '',
  });

  @override
  String toString() => name;
}
