import 'package:flutter/material.dart';

import '../../../cards/card.dart' as game_card;
import '../../../cards/card_definitions.dart';
import '../game/game_page.dart';

class MainMenuPage extends StatelessWidget {
  const MainMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/images/ui/screen_background.jpg',
              fit: BoxFit.cover,
            ),
            const DecoratedBox(
              decoration: BoxDecoration(color: Color(0x99000000)),
            ),
            LayoutBuilder(
              builder: (context, constraints) {
                final compact = constraints.maxWidth < 720;
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(
                        compact ? 20 : 42,
                        compact ? 18 : 34,
                        compact ? 20 : 42,
                        compact ? 20 : 34,
                      ),
                      child: compact
                          ? _CompactMenu(height: constraints.maxHeight)
                          : _WideMenu(height: constraints.maxHeight),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _CompactMenu extends StatelessWidget {
  final double height;

  const _CompactMenu({required this.height});

  @override
  Widget build(BuildContext context) {
    final showcaseHeight = (height * 0.36).clamp(210.0, 320.0).toDouble();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _BrandMark(compact: true),
        const SizedBox(height: 18),
        SizedBox(height: showcaseHeight, child: const _MenuShowcase()),
        const SizedBox(height: 22),
        _MenuActions(compact: true),
      ],
    );
  }
}

class _WideMenu extends StatelessWidget {
  final double height;

  const _WideMenu({required this.height});

  @override
  Widget build(BuildContext context) {
    final showcaseHeight = (height * 0.58).clamp(360.0, 560.0).toDouble();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Expanded(child: _BrandMark()),
            const SizedBox(width: 34),
            SizedBox(width: 330, child: _MenuActions(compact: false)),
          ],
        ),
        const SizedBox(height: 28),
        SizedBox(height: showcaseHeight, child: const _MenuShowcase()),
      ],
    );
  }
}

class _BrandMark extends StatelessWidget {
  final bool compact;

  const _BrandMark({this.compact = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
          compact ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Text(
          'Cardmate',
          textAlign: compact ? TextAlign.center : TextAlign.left,
          style: TextStyle(
            color: const Color(0xFFF7E8C6),
            fontSize: compact ? 50 : 72,
            height: 0.92,
            fontWeight: FontWeight.w900,
            letterSpacing: 0,
            shadows: const [
              Shadow(
                color: Color(0xFF000000),
                blurRadius: 16,
                offset: Offset(0, 4),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Draw the rule. Break the board.',
          textAlign: compact ? TextAlign.center : TextAlign.left,
          style: TextStyle(
            color: const Color(0xFFD6B05F),
            fontSize: compact ? 17 : 22,
            fontWeight: FontWeight.w800,
            letterSpacing: 0,
          ),
        ),
      ],
    );
  }
}

class _MenuActions extends StatelessWidget {
  final bool compact;

  const _MenuActions({required this.compact});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _MenuButton(
          label: 'Versus Computer',
          icon: Icons.play_arrow_rounded,
          primary: true,
          height: compact ? 56 : 62,
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const GamePage(
                  mode: GameMode.versusComputer,
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 12),
        _MenuButton(
          label: 'Two Player',
          icon: Icons.people_alt_rounded,
          height: compact ? 50 : 54,
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const GamePage(mode: GameMode.twoPlayer),
              ),
            );
          },
        ),
        const SizedBox(height: 12),
        _MenuButton(
          label: 'Card Deck',
          icon: Icons.style_rounded,
          height: compact ? 50 : 54,
          onPressed: () => _showCardDeck(context),
        ),
      ],
    );
  }

  void _showCardDeck(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => const _CardDeckSheet(),
    );
  }
}

class _MenuButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool primary;
  final double height;
  final VoidCallback onPressed;

  const _MenuButton({
    required this.label,
    required this.icon,
    required this.height,
    required this.onPressed,
    this.primary = false,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(10),
        child: Ink(
          height: height,
          decoration: BoxDecoration(
            image: const DecorationImage(
              image: AssetImage('assets/images/ui/button_surface.jpg'),
              fit: BoxFit.cover,
            ),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color:
                  primary ? const Color(0xFFF0C56C) : const Color(0xFFD6A84B),
              width: primary ? 2 : 1.5,
            ),
            boxShadow: [
              if (primary)
                const BoxShadow(
                  color: Color(0x662B1604),
                  blurRadius: 18,
                  offset: Offset(0, 8),
                ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: const Color(0xFFF0C56C),
                size: primary ? 30 : 24,
              ),
              const SizedBox(width: 10),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: const Color(0xFFF7E8C6),
                    fontSize: primary ? 22 : 18,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuShowcase extends StatelessWidget {
  const _MenuShowcase();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        image: const DecorationImage(
          image: AssetImage('assets/images/ui/board_tray.jpg'),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(Color(0x66000000), BlendMode.darken),
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFD6A84B), width: 2),
        boxShadow: const [
          BoxShadow(
            color: Color(0xAA000000),
            blurRadius: 26,
            offset: Offset(0, 14),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          fit: StackFit.expand,
          children: const [
            _ShowcasePiece(
              asset: 'assets/images/pieces/white_king.png',
              alignment: Alignment(-0.72, 0.45),
              sizeFactor: 0.46,
              opacity: 0.82,
            ),
            _ShowcasePiece(
              asset: 'assets/images/pieces/black_knight.png',
              alignment: Alignment(0.68, -0.26),
              sizeFactor: 0.36,
              opacity: 0.72,
            ),
            _ShowcaseDeck(),
          ],
        ),
      ),
    );
  }
}

class _ShowcasePiece extends StatelessWidget {
  final String asset;
  final Alignment alignment;
  final double sizeFactor;
  final double opacity;

  const _ShowcasePiece({
    required this.asset,
    required this.alignment,
    required this.sizeFactor,
    required this.opacity,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: FractionallySizedBox(
        widthFactor: sizeFactor,
        heightFactor: sizeFactor,
        child: Opacity(
          opacity: opacity,
          child: Image.asset(asset, fit: BoxFit.contain),
        ),
      ),
    );
  }
}

class _ShowcaseDeck extends StatelessWidget {
  const _ShowcaseDeck();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: const Alignment(0.2, 0.08),
      child: FractionallySizedBox(
        widthFactor: 0.54,
        heightFactor: 0.78,
        child: Image.asset(
          'assets/images/ui/deck_stack.png',
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}

class _CardDeckSheet extends StatelessWidget {
  const _CardDeckSheet();

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height * 0.72;
    final drawProbabilityLabel =
        _drawProbabilityLabel(Cards.sampleDeck.length);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        child: DecoratedBox(
          decoration: BoxDecoration(
            image: const DecorationImage(
              image: AssetImage('assets/images/ui/panel_surface.jpg'),
              fit: BoxFit.cover,
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFD6A84B), width: 2),
          ),
          child: SizedBox(
            height: height,
            child: Column(
              children: [
                Padding(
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
                ),
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(12, 0, 12, 14),
                    itemCount: Cards.sampleDeck.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      return _DeckCard(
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

  String _drawProbabilityLabel(int deckSize) {
    final percent = 100 / deckSize;
    return '${percent.toStringAsFixed(1)}% draw chance';
  }
}

class _DeckCard extends StatelessWidget {
  final game_card.Card card;
  final String drawProbabilityLabel;

  const _DeckCard({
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
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                card.artAsset.replaceFirst(
                  'assets/images/cards/',
                  'assets/images/cards/mobile/',
                ),
                width: 94,
                height: 120,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    card.name,
                    style: const TextStyle(
                      color: Color(0xFFF7E8C6),
                      fontSize: 21,
                      height: 1.04,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 7),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: const Color(0x332B1604),
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: const Color(0x80D6A84B)),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 4,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.casino_rounded,
                            size: 14,
                            color: Color(0xFFD6B05F),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            drawProbabilityLabel,
                            style: const TextStyle(
                              color: Color(0xFFEFD394),
                              fontSize: 12,
                              height: 1,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    card.ruleText.replaceAll('\n', ' '),
                    style: const TextStyle(
                      color: Color(0xDDF5EBD5),
                      fontSize: 15,
                      height: 1.22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (card.flavorText.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(
                      card.flavorText.replaceAll('\n', ' '),
                      style: const TextStyle(
                        color: Color(0xBFD6B05F),
                        fontSize: 11,
                        height: 1.18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
