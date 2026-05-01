import '../../../cards/card.dart' as game_card;
import '../../../models/board.dart';
import '../../../models/move.dart';

class GameHistoryEntry {
  final int turnNumber;
  final String player;
  final game_card.Card card;
  final Move? move;
  final Board boardBefore;
  final Board boardAfter;
  final String note;

  const GameHistoryEntry({
    required this.turnNumber,
    required this.player,
    required this.card,
    required this.move,
    required this.boardBefore,
    required this.boardAfter,
    required this.note,
  });

  String get title => move == null ? '$player skipped' : '$player moved';

  String get detail {
    final moveText = move == null ? note : move.toString();
    return 'Turn $turnNumber | ${card.name} | $moveText';
  }
}
