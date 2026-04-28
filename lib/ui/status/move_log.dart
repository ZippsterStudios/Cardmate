import 'package:flutter/material.dart';

class MoveLog extends StatelessWidget {
  final List<String> moves;

  const MoveLog({super.key, required this.moves});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0x662E3027),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0x1FD6B05F)),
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
                const Text(
                  'Opening position',
                  style: TextStyle(color: Color(0x99F5EBD5)),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
