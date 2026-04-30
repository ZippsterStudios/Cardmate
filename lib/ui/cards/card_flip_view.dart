import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../cards/card.dart' as game_card;
import 'card_art.dart';

class AnimatedCardFlip extends StatefulWidget {
  final game_card.Card? card;
  final int flipToken;

  const AnimatedCardFlip({
    super.key,
    required this.card,
    required this.flipToken,
  });

  @override
  State<AnimatedCardFlip> createState() => _AnimatedCardFlipState();
}

class _AnimatedCardFlipState extends State<AnimatedCardFlip>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _turn;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 760),
    );
    _turn = CurvedAnimation(parent: _controller, curve: Curves.easeInOutCubic);
  }

  @override
  void didUpdateWidget(covariant AnimatedCardFlip oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.flipToken != widget.flipToken) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final flip = AnimatedBuilder(
          animation: _turn,
          builder: (context, _) {
            final angle = _turn.value * math.pi;
            final showFace = angle > math.pi / 2 && widget.card != null;
            return Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.0012)
                ..rotateY(angle),
              child: showFace
                  ? Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.identity()..rotateY(math.pi),
                      child: CardFace(card: widget.card!),
                    )
                  : const CardBack(),
            );
          },
        );
        if (!constraints.hasBoundedWidth || !constraints.hasBoundedHeight) {
          return AspectRatio(aspectRatio: 2.2, child: flip);
        }
        return SizedBox.expand(child: flip);
      },
    );
  }
}
