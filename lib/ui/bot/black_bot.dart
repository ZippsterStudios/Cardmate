import '../../ai/search/cardmate_search_bot.dart';
import '../../ai/search/search_config.dart';
import '../../game/game_state.dart';
import '../../models/move.dart';
import 'bot_difficulty.dart';

class BlackBot {
  final BotDifficulty difficulty;
  final CardmateSearchBot _searchBot;

  BlackBot._(this.difficulty)
      : _searchBot = CardmateSearchBot(
          config: _configFor(difficulty),
        );

  static final fallback = BlackBot._(BotDifficulty.medium);

  static Future<BlackBot> load({
    BotDifficulty difficulty = BotDifficulty.medium,
  }) async {
    return BlackBot._(difficulty);
  }

  bool get usesSearchBot => true;

  Move chooseMove(GameState state, List<Move> validMoves) {
    return _searchBot.chooseMove(state, validMoves);
  }
}

SearchConfig _configFor(BotDifficulty difficulty) {
  switch (difficulty) {
    case BotDifficulty.easy:
      return const SearchConfig(depth: 0, beamWidth: 8, noise: 120);
    case BotDifficulty.medium:
      return const SearchConfig(depth: 1, beamWidth: 10, noise: 20);
    case BotDifficulty.hard:
      return const SearchConfig(depth: 2, beamWidth: 12, noise: 0);
  }
}
