import 'package:flutter/material.dart';

import '../../models/piece.dart';

class PromotionDialog extends StatelessWidget {
  const PromotionDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: const Color(0xFF17110D),
      title: const Text('Promote Pawn'),
      content: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _PromotionChoice(type: PieceType.queen, label: 'Queen'),
          _PromotionChoice(type: PieceType.rook, label: 'Rook'),
          _PromotionChoice(type: PieceType.bishop, label: 'Bishop'),
          _PromotionChoice(type: PieceType.knight, label: 'Knight'),
        ],
      ),
    );
  }
}

class _PromotionChoice extends StatelessWidget {
  final PieceType type;
  final String label;

  const _PromotionChoice({required this.type, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: OutlinedButton(
        onPressed: () => Navigator.of(context).pop(type),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_glyph(type), style: const TextStyle(fontSize: 34)),
            Text(label),
          ],
        ),
      ),
    );
  }

  String _glyph(PieceType type) {
    return switch (type) {
      PieceType.queen => '♕',
      PieceType.rook => '♖',
      PieceType.bishop => '♗',
      PieceType.knight => '♘',
      PieceType.pawn => '♙',
      PieceType.king => '♔',
    };
  }
}
