import 'dart:math';

import 'package:flutter/material.dart';

import '../../../cards/card.dart' as game_card;
import '../../../cards/card_definitions.dart';
import '../../../cards/card_draw_config.dart';
import '../../../game/game_state.dart';
import '../../../game/interactive_game_controller.dart';
import '../../../game/turn_manager.dart';
import '../../../models/board.dart';
import '../../../models/board_copy.dart';
import '../../../models/move.dart';
import '../../../models/piece.dart';
import '../../../models/position.dart';
import '../../bot/bot_difficulty.dart';
import '../../bot/black_bot.dart';
import '../../cards/card_flip_view.dart';
import '../../cards/rule_text_formatter.dart';
import '../../cards/card_summary.dart';
import '../../dialogs/promotion_dialog.dart';
import '../../layout/fantasy_top_bar.dart';
import '../../layout/game_layout.dart';
import '../../status/captured_rail.dart';
import '../../status/game_status_panel.dart';
import 'game_history.dart';

part 'game_page_bot.dart';
part 'game_page_actions.dart';
part 'game_page_turn_helpers.dart';
part 'game_page_review.dart';

enum GameMode {
  twoPlayer,
  versusComputer,
}

class GamePage extends StatefulWidget {
  final GameMode mode;
  final BotDifficulty botDifficulty;

  const GamePage({
    super.key,
    this.mode = GameMode.versusComputer,
    this.botDifficulty = BotDifficulty.medium,
  });

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  late InteractiveGameController _controller;
  Position? _selected;
  game_card.Card? _displayCard;
  BlackBot _blackBot = BlackBot.fallback;
  String _message = 'White to move';
  String? _skipNotice;
  Move? _lastMove;
  int? _reviewIndex;
  final List<Piece> _capturedWhite = [];
  final List<Piece> _capturedBlack = [];
  final List<String> _moveLog = [];
  final List<GameHistoryEntry> _history = [];
  int _flipToken = 0;
  int _gameToken = 0;
  bool _botThinking = false;
  bool _autoDrawing = false;
  bool _awaitingSkipAcknowledgement = false;

  bool get _usesComputerOpponent => widget.mode == GameMode.versusComputer;

  @override
  void initState() {
    super.initState();
    _startNewGame();
    if (_usesComputerOpponent) _loadBot();
  }

  void _update(VoidCallback change) => setState(change);

  @override
  Widget build(BuildContext context) {
    final reviewEntry = _reviewEntry;
    return Scaffold(
      body: SafeArea(
        child: GameLayout(
          topBar: FantasyTopBar(
            turnLabel: _currentPlayer(),
            turnNumber: _controller.state.turnNumber,
          ),
          board: reviewEntry?.boardAfter ?? _controller.state.board,
          selected: _selected,
          lastMove: reviewEntry?.move ?? _lastMove,
          validMoves: reviewEntry == null ? _controller.validMoves : const [],
          onSquareTap: _tapSquare,
          leftRail: CapturedRail(
            label: 'Captured Black',
            pieces: _capturedBlack,
            lightPieces: false,
          ),
          rightRail: CapturedRail(
            label: 'Captured White',
            pieces: _capturedWhite,
            lightPieces: true,
          ),
          bottomPanel: _rulePanel(),
        ),
      ),
    );
  }

  Widget _rulePanel() {
    return GameStatusPanel(
      turnLabel: _currentPlayer(),
      turnNumber: _controller.state.turnNumber,
      winnerLabel: _winnerLabel(),
      message: _message,
      ruleDescription: _ruleDescription(),
      canDraw: _canHumanAct(),
      canAcknowledgeSkip: _awaitingSkipAcknowledgement,
      isGameOver: _controller.state.isGameOver,
      botThinking: _botThinking,
      moveLog: _moveLog,
      onDraw: _drawCard,
      onAcknowledgeSkip: _acknowledgeSkippedTurn,
      onNewGame: () => setState(_startNewGame),
      onMainMenu: _returnToMainMenu,
      playbackLabel: _playbackLabel(),
      canPlaybackPrevious: _canPlaybackPrevious,
      canPlaybackNext: _canPlaybackNext,
      onPlaybackPrevious: _playbackPrevious,
      onPlaybackNext: _playbackNext,
      card: AnimatedCardFlip(
        card: _reviewEntry?.card ?? _displayCard,
        flipToken: _flipToken,
      ),
    );
  }

  String _ruleDescription() {
    final skipNotice = _skipNotice;
    if (skipNotice != null) return skipNotice;

    final card = _displayCard;
    if (card == null) return '';
    final text = card.ruleText.isEmpty ? cardSummary(card.name) : card.ruleText;
    return formatRuleDescription(text);
  }

  String _currentPlayer() => _controller.state.isWhiteTurn ? 'White' : 'Black';

  String? _winnerLabel() {
    if (!_controller.state.isGameOver) return null;
    final winnerIsWhite = _controller.state.winnerIsWhite;
    if (winnerIsWhite == null) return 'Draw';
    return winnerIsWhite ? 'White won' : 'Black won';
  }

  String _winner() =>
      _controller.state.winnerIsWhite == true ? 'White' : 'Black';

  void _returnToMainMenu() {
    Navigator.of(context).maybePop();
  }
}
