import 'package:flutter/material.dart';

import '../../cards/card.dart' as game_card;
import 'active_rule_badge.dart';
import 'card_summary.dart';
import 'rule_parchment.dart';

class CardCopy extends StatelessWidget {
  final game_card.Card card;

  const CardCopy({super.key, required this.card});

  @override
  Widget build(BuildContext context) {
    final rule = card.ruleText.isEmpty ? cardSummary(card.name) : card.ruleText;
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child:
                Text(card.name, style: Theme.of(context).textTheme.titleLarge),
          ),
          const SizedBox(height: 6),
          const ActiveRuleBadge(),
          const SizedBox(height: 10),
          Expanded(child: RuleParchment(text: rule)),
          if (card.flavorText.isNotEmpty) _FlavorText(text: card.flavorText),
        ],
      ),
    );
  }
}

class _FlavorText extends StatelessWidget {
  final String text;

  const _FlavorText({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Text(
        text.replaceAll('\n', '  '),
        textAlign: TextAlign.center,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          color: Color(0xFFD6B05F),
          fontSize: 11,
          fontStyle: FontStyle.italic,
          fontWeight: FontWeight.w800,
          height: 1.1,
        ),
      ),
    );
  }
}
