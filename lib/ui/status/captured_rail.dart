import 'package:flutter/material.dart';

import '../../models/piece.dart';
import '../board/piece_glyph.dart';
import '../shared/fantasy_panel.dart';

class CapturedRail extends StatelessWidget {
  final String label;
  final List<Piece> pieces;
  final bool lightPieces;

  const CapturedRail({
    super.key,
    required this.label,
    required this.pieces,
    required this.lightPieces,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxHeight <= 70) {
          return _compact(context);
        }
        return _tall(context);
      },
    );
  }

  Widget _tall(BuildContext context) {
    return FantasyPanel(
      radius: 10,
      padding: const EdgeInsets.fromLTRB(8, 16, 8, 10),
      child: Column(
        children: [
          Text(
            label,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.labelLarge,
          ),
          const Divider(color: Color(0xFFD6A84B), height: 24),
          Expanded(
            child: pieces.isEmpty
                ? const Center(
                    child: Text(
                      'None',
                      style: TextStyle(color: Color(0x88F5EBD5)),
                    ),
                  )
                : ListView.separated(
                    itemCount: pieces.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      return SizedBox.square(
                        dimension: 46,
                        child: PieceGlyph(piece: pieces[index]),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _compact(BuildContext context) {
    return FantasyPanel(
      radius: 8,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      child: Row(
        children: [
          Text(
            label.replaceFirst('Captured ', ''),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.labelLarge,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: pieces.isEmpty
                ? const Text(
                    'None',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.right,
                    style: TextStyle(color: Color(0x88F5EBD5)),
                  )
                : ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: pieces.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 4),
                    itemBuilder: (context, index) {
                      return SizedBox.square(
                        dimension: 30,
                        child: PieceGlyph(piece: pieces[index]),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
