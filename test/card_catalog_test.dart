import 'package:cardmate/cards/card_definitions.dart';
import 'package:test/test.dart';

void main() {
  test('sample deck contains every required card exactly once', () {
    final names = Cards.sampleDeck.map((card) => card.name).toList();

    expect(names.toSet(), hasLength(names.length));
    expect(
        names,
        containsAll([
          'Standard Turn',
          'Ruthless Freedom',
          'Bloodlust',
          'Pacifist',
          'Equal Trade',
          'Cold-Blooded Killer',
          'Calculated Sacrifice',
          'Pawn Only',
          'Knight Only',
          'Diagonal Only',
          'Straight Only',
          'Royal Only',
          'Power Pieces',
          'Agile Pieces',
          'Single Step',
          'No Pawns',
          'No Royals',
        ]));
  });
}
