import '../rules/base_rule.dart';
import 'card.dart';

const cardArtPath = 'assets/images/cards';

Card buildCard({
  required String name,
  required List<Rule> rules,
  required String art,
  String symbol = '✦',
  String ruleText = '',
  String flavorText = '',
}) {
  return Card(
    name: name,
    symbol: symbol,
    ruleText: ruleText,
    flavorText: flavorText,
    artAsset: '$cardArtPath/$art.jpg',
    rules: rules,
  );
}
