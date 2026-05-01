import 'package:flutter/material.dart';

import '../styles/style_scope.dart';

class StatusMessage extends StatelessWidget {
  final String message;
  final String detail;
  final bool botThinking;

  const StatusMessage({
    super.key,
    required this.message,
    this.detail = '',
    required this.botThinking,
  });

  @override
  Widget build(BuildContext context) {
    final style = StyleScope.of(context);
    return _StatusBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              if (botThinking) ...[
                const SizedBox.square(
                  dimension: 14,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                const SizedBox(width: 8),
              ],
              Expanded(
                child: Text(
                  message,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
          if (detail.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              detail,
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: style.mutedText,
                fontSize: 11,
                height: 1.1,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class TurnBadge extends StatelessWidget {
  final int turnNumber;
  final String turnLabel;

  const TurnBadge({
    super.key,
    required this.turnNumber,
    required this.turnLabel,
  });

  @override
  Widget build(BuildContext context) {
    return _StatusBox(
      child: Text(
        'Turn $turnNumber  |  $turnLabel',
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.titleMedium,
      ),
    );
  }
}

class _StatusBox extends StatelessWidget {
  final Widget child;

  const _StatusBox({required this.child});

  @override
  Widget build(BuildContext context) {
    final style = StyleScope.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: style.panel,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: style.panelBorder.withValues(alpha: 0.55)),
      ),
      child: Padding(padding: const EdgeInsets.all(8), child: child),
    );
  }
}
