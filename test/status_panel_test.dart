import 'package:cardmate/ui/status/game_status_panel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('game status shows a large winner result', (tester) async {
    await tester.pumpWidget(_statusPanel(winnerLabel: 'White won'));

    expect(find.text('WHITE WON'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('game status exposes playback controls after game over',
      (tester) async {
    var previous = 0;
    var next = 0;
    await tester.pumpWidget(_statusPanel(
      winnerLabel: 'Black won',
      playbackLabel: '2/4  Turn 2 | Bloodlust | BQ d8 x WN d2',
      onPlaybackPrevious: () => previous++,
      onPlaybackNext: () => next++,
    ));

    expect(find.textContaining('Bloodlust'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.chevron_left_rounded));
    await tester.tap(find.byIcon(Icons.chevron_right_rounded));
    expect(previous, 1);
    expect(next, 1);
  });
}

Widget _statusPanel({
  required String winnerLabel,
  String? playbackLabel,
  VoidCallback? onPlaybackPrevious,
  VoidCallback? onPlaybackNext,
}) {
  return Directionality(
    textDirection: TextDirection.ltr,
    child: SizedBox(
      width: 390,
      height: 220,
      child: GameStatusPanel(
        turnLabel: 'Black',
        turnNumber: 9,
        winnerLabel: winnerLabel,
        message: 'Black wins by king capture',
        ruleDescription: '',
        canDraw: false,
        canAcknowledgeSkip: false,
        isGameOver: true,
        botThinking: false,
        moveLog: const [],
        onDraw: () {},
        onAcknowledgeSkip: () {},
        onNewGame: () {},
        onMainMenu: () {},
        playbackLabel: playbackLabel,
        canPlaybackPrevious: playbackLabel != null,
        canPlaybackNext: playbackLabel != null,
        onPlaybackPrevious: onPlaybackPrevious ?? () {},
        onPlaybackNext: onPlaybackNext ?? () {},
        card: const SizedBox.shrink(),
      ),
    ),
  );
}
