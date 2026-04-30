import 'package:flutter/material.dart';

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
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0x66181612),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0x88D6A84B)),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 6, 8, 7),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
                height: 16,
                child: _TitleRow(title: title, active: botThinking)),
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
            style: const TextStyle(
              color: Color(0xFFD6B05F),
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
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxLines =
            (constraints.maxHeight / 15).floor().clamp(2, 7).toInt();
        return Text(
          text,
          maxLines: maxLines,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Color(0xFFF5EBD5),
            fontSize: 13,
            height: 1.08,
            fontWeight: FontWeight.w800,
          ),
        );
      },
    );
  }
}
