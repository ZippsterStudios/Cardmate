import 'package:flutter/material.dart';

import 'compact_top_bar.dart';
import 'wide_top_bar.dart';

class FantasyTopBar extends StatelessWidget {
  final String turnLabel;
  final int turnNumber;

  const FantasyTopBar({
    super.key,
    required this.turnLabel,
    required this.turnNumber,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 760) {
          return CompactTopBar(
            turnNumber: turnNumber,
            turnLabel: turnLabel,
          );
        }
        return WideTopBar(
          turnNumber: turnNumber,
          turnLabel: turnLabel,
        );
      },
    );
  }
}
