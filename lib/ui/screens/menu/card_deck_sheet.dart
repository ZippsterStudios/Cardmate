import 'package:flutter/material.dart';

import '../../../cards/card.dart' as game_card;
import '../../../cards/card_definitions.dart';
import 'deck_card_details.dart';

void showCardDeck(BuildContext context) {
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (context) => const CardDeckSheet(),
  );
}

class CardDeckSheet extends StatelessWidget {
  const CardDeckSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height * 0.72;
    final drawProbabilityLabel = _drawProbabilityLabel(Cards.sampleDeck.length);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        child: DecoratedBox(
          decoration: _panelDecoration(),
          child: SizedBox(
            height: height,
            child: Column(
              children: [
                const _SheetHeader(),
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(12, 0, 12, 14),
                    itemCount: Cards.sampleDeck.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      return DeckCard(
                        card: Cards.sampleDeck[index],
                        drawProbabilityLabel: drawProbabilityLabel,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  BoxDecoration _panelDecoration() {
    return BoxDecoration(
      image: const DecorationImage(
        image: AssetImage('assets/images/ui/panel_surface.jpg'),
        fit: BoxFit.cover,
      ),
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: const Color(0xFFD6A84B), width: 2),
    );
  }

  String _drawProbabilityLabel(int deckSize) {
    final percent = 100 / deckSize;
    return '${percent.toStringAsFixed(1)}% draw chance';
  }
}

class _SheetHeader extends StatelessWidget {
  const _SheetHeader();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 8, 8),
      child: Row(
        children: [
          const Expanded(
            child: Text(
              'Card Deck',
              style: TextStyle(
                color: Color(0xFFF7E8C6),
                fontSize: 24,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          IconButton(
            tooltip: 'Close',
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.close_rounded),
          ),
        ],
      ),
    );
  }
}

class DeckCard extends StatelessWidget {
  final game_card.Card card;
  final String drawProbabilityLabel;

  const DeckCard({
    super.key,
    required this.card,
    required this.drawProbabilityLabel,
  });

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0x8812110D),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0x88D6A84B)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CardArt(card: card),
            const SizedBox(width: 12),
            Expanded(
              child: DeckCardCopy(
                card: card,
                drawProbabilityLabel: drawProbabilityLabel,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
