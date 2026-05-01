import 'package:cardmate/cards/card_definitions.dart';
import 'package:cardmate/cards/card_draw_config.dart';
import 'package:cardmate/game/turn_manager.dart';
import 'package:test/test.dart';

void main() {
  group('card deck', () {
    test('weighted deck respects zero-probability cards', () {
      final deck = CardDeck.weighted(CardDrawConfig([
        CardDrawWeight(card: Cards.standardTurn, weight: 0),
        CardDrawWeight(card: Cards.pawnOnly, weight: 1),
      ]));

      final draws = List.generate(20, (_) => deck.draw().name).toSet();

      expect(draws, {Cards.pawnOnly.name});
    });

    test('card draw config rejects invalid probability sets', () {
      expect(() => CardDrawConfig([]), throwsArgumentError);
      expect(
        () => CardDrawConfig([
          CardDrawWeight(card: Cards.standardTurn, weight: -1),
        ]),
        throwsArgumentError,
      );
      expect(
        () => CardDrawConfig([
          CardDrawWeight(card: Cards.standardTurn, weight: 0),
        ]),
        throwsArgumentError,
      );
    });
  });
}
