import 'package:cardmate/main.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<void> openGame(WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Cardmate'), findsOneWidget);
    expect(find.text('Versus Computer'), findsOneWidget);
    expect(find.text('Two Player'), findsOneWidget);

    await tester.tap(find.text('Versus Computer'));
    await tester.pump(const Duration(milliseconds: 400));
  }

  testWidgets('game UI draws a card with a flipping card surface',
      (tester) async {
    await openGame(tester);

    expect(find.text('Cardmate'), findsOneWidget);
    expect(find.textContaining('Draw'), findsWidgets);

    await tester.pump(const Duration(milliseconds: 1500));

    expect(find.textContaining('ShadowKnight'), findsOneWidget);
    expect(find.textContaining('IronRegent'), findsOneWidget);
    expect(find.text('New Game'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('game UI fits a phone-sized viewport', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await openGame(tester);
    await tester.pump(const Duration(milliseconds: 1500));

    expect(find.text('Cardmate'), findsOneWidget);
    expect(find.text('Draw'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('main menu opens the card deck preview', (tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Card Deck'));
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('Standard Turn'), findsWidgets);
    expect(find.text('Ruthless Freedom'), findsWidgets);

    await tester.pumpWidget(const SizedBox.shrink());
  });
}
