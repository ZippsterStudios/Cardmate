import 'package:flutter/material.dart';

import '../../cards/card.dart' as game_card;
import 'active_rule_badge.dart';
import 'card_medallion.dart';
import 'card_shell.dart';
import 'card_summary.dart';

class CardFace extends StatelessWidget {
  final game_card.Card card;

  const CardFace({super.key, required this.card});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 270 || constraints.maxHeight < 120) {
          return _CompactCardFace(card: card);
        }
        return CardShell(
          child: Row(
            children: [
              Expanded(flex: 4, child: _CardIllustration(card: card)),
              Expanded(flex: 6, child: _CardCopy(card: card)),
            ],
          ),
        );
      },
    );
  }
}

class _CompactCardFace extends StatelessWidget {
  final game_card.Card card;

  const _CompactCardFace({required this.card});

  @override
  Widget build(BuildContext context) {
    final rule = card.ruleText.isEmpty ? cardSummary(card.name) : card.ruleText;
    return CardShell(
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(_mobileArtAsset(card.artAsset), fit: BoxFit.cover),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xDD080604), Color(0x9917110D)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
            ),
          ),
          Positioned(
            left: 10,
            top: 10,
            child: CardMedallion(symbol: card.symbol),
          ),
          Positioned(
            left: 62,
            right: 12,
            top: 12,
            child: Text(
              card.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Color(0xFFF5EBD5),
                fontWeight: FontWeight.w900,
                fontSize: 13,
              ),
            ),
          ),
          Positioned(
            left: 62,
            right: 12,
            bottom: 12,
            child: Text(
              rule,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Color(0xFFD6B05F),
                fontWeight: FontWeight.w800,
                fontSize: 11,
                height: 1.05,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

String _mobileArtAsset(String asset) {
  return asset.replaceFirst(
      'assets/images/cards/', 'assets/images/cards/mobile/');
}

class _CardIllustration extends StatelessWidget {
  final game_card.Card card;

  const _CardIllustration({required this.card});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(card.artAsset, fit: BoxFit.cover),
        const DecoratedBox(
          decoration: BoxDecoration(
            border: Border(right: BorderSide(color: Color(0xFFD6A84B))),
          ),
        ),
        Positioned(
          left: 10,
          top: 10,
          child: CardMedallion(symbol: card.symbol),
        ),
      ],
    );
  }
}

class _CardCopy extends StatelessWidget {
  final game_card.Card card;

  const _CardCopy({required this.card});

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
          Expanded(child: _RuleParchment(text: rule)),
          if (card.flavorText.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              card.flavorText.replaceAll('\n', '  '),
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
          ],
        ],
      ),
    );
  }
}

class _RuleParchment extends StatelessWidget {
  final String text;

  const _RuleParchment({required this.text});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        image: const DecorationImage(
          image: AssetImage('assets/images/ui/parchment_rule_panel.jpg'),
          fit: BoxFit.cover,
        ),
        border: Border.all(color: const Color(0xFF8B6A31), width: 1.5),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Text(
            text,
            textAlign: TextAlign.center,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Color(0xFF17110D),
              fontSize: 14,
              height: 1.2,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}
