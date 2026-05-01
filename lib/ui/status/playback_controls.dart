import 'package:flutter/material.dart';

import 'fantasy_action_button.dart';

class PlaybackControls extends StatelessWidget {
  final String label;
  final bool canPrevious;
  final bool canNext;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  const PlaybackControls({
    super.key,
    required this.label,
    required this.canPrevious,
    required this.canNext,
    required this.onPrevious,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 42,
          child: FantasyActionButton(
            onPressed: canPrevious ? onPrevious : null,
            icon: Icons.chevron_left_rounded,
            label: '',
          ),
        ),
        const SizedBox(width: 7),
        Expanded(
          child: Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12),
          ),
        ),
        const SizedBox(width: 7),
        SizedBox(
          width: 42,
          child: FantasyActionButton(
            onPressed: canNext ? onNext : null,
            icon: Icons.chevron_right_rounded,
            label: '',
          ),
        ),
      ],
    );
  }
}
