import 'package:flutter/material.dart';

import '../styles/style_scope.dart';

class InstructionBox extends StatelessWidget {
  final String title;
  final String text;
  final bool botThinking;

  const InstructionBox({
    super.key,
    required this.title,
    required this.text,
    required this.botThinking,
  });

  @override
  Widget build(BuildContext context) {
    final style = StyleScope.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: style.panel,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: style.panelBorder.withValues(alpha: 0.55)),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 6, 8, 7),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 16,
              child: _TitleRow(title: title, active: botThinking),
            ),
            const SizedBox(height: 2),
            Expanded(child: _BodyText(text: text)),
          ],
        ),
      ),
    );
  }
}

class _TitleRow extends StatelessWidget {
  final String title;
  final bool active;

  const _TitleRow({required this.title, required this.active});

  @override
  Widget build(BuildContext context) {
    final style = StyleScope.of(context);
    return Row(
      children: [
        if (active) ...[
          const SizedBox.square(
            dimension: 12,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
          const SizedBox(width: 6),
        ],
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: style.primary,
              fontSize: 11,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ],
    );
  }
}

class _BodyText extends StatelessWidget {
  final String text;

  const _BodyText({required this.text});

  @override
  Widget build(BuildContext context) {
    final style = StyleScope.of(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxLines =
            (constraints.maxHeight / 15).floor().clamp(2, 7).toInt();
        return Text(
          text,
          maxLines: maxLines,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: style.text,
            fontSize: 13,
            height: 1.08,
            fontWeight: FontWeight.w800,
          ),
        );
      },
    );
  }
}
