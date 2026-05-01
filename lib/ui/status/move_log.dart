import 'package:flutter/material.dart';

import '../styles/style_scope.dart';

class MoveLog extends StatelessWidget {
  final List<String> moves;

  const MoveLog({super.key, required this.moves});

  @override
  Widget build(BuildContext context) {
    final style = StyleScope.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: style.panel,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: style.panelBorder.withValues(alpha: 0.25)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Move Log', style: Theme.of(context).textTheme.labelLarge),
              const SizedBox(height: 6),
              for (final move in moves)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child:
                      Text(move, maxLines: 1, overflow: TextOverflow.ellipsis),
                ),
              if (moves.isEmpty)
                Text(
                  'Opening position',
                  style: TextStyle(color: style.mutedText),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
