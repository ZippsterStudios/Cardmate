import 'package:cardmate/ai/encoder.dart';
import 'package:cardmate/cards/card_definitions.dart';
import 'package:cardmate/models/piece.dart';
import 'package:test/test.dart';

import 'helpers.dart';

void main() {
  test('encodes board, active card, and side to move', () {
    final state = stateWith(
      card: Cards.bloodlust,
      isWhiteTurn: false,
      board: boardWith([
        piece(PieceType.king, true, 4, 0),
        piece(PieceType.queen, false, 3, 7),
      ]),
    );

    final tensor = encodeGameState(state);

    expect(tensor.length, encodedGameStateSize);
    expect(tensor.values[4 * 12 + PieceType.king.index], 1);
    expect(tensor.values[(7 * 8 + 3) * 12 + 6 + PieceType.queen.index], 1);
    expect(tensor.values[boardFeatureCount + CardType.bloodlust.index], 1);
    expect(tensor.values.last, 0);
  });

  test('maps every sample card to one unique card type', () {
    final cardTypes = Cards.sampleDeck.map(cardTypeFor).toSet();

    expect(cardTypes, hasLength(CardType.values.length));
  });
}
