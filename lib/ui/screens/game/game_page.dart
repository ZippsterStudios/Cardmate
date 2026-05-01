import 'dart:math';

import 'package:flutter/material.dart';

import '../../../cards/card.dart' as game_card;
import '../../../cards/card_definitions.dart';
import '../../../cards/card_draw_config.dart';
import '../../../game/game_state.dart';
import '../../../game/interactive_game_controller.dart';
import '../../../game/turn_manager.dart';
import '../../../models/board.dart';
import '../../../models/move.dart';
import '../../../models/piece.dart';
import '../../../models/position.dart';
import '../../bot/black_bot.dart';
import '../../cards/card_flip_view.dart';
import '../../cards/card_summary.dart';
import '../../dialogs/promotion_dialog.dart';
import '../../layout/fantasy_top_bar.dart';
import '../../layout/game_layout.dart';
import '../../status/captured_rail.dart';
import '../../status/game_status_panel.dart';

part 'game_page_bot.dart';
part 'game_page_actions.dart';

enum GameMode {
  twoPlayer,
  versusComputer,
}

class GamePage extends StatefulWidget {
  final GameMode mode;

  const GamePage({
    super.key,
    this.mode = GameMode.versusComputer,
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
  final List<Piece> _capturedWhite = [];
  final List<Piece> _capturedBlack = [];
  final List<String> _moveLog = [];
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
    return Scaffold(
      body: SafeArea(
        child: GameLayout(
          topBar: FantasyTopBar(
            turnLabel: _currentPlayer(),
            turnNumber: _controller.state.turnNumber,
          ),
          board: _controller.state.board,
          selected: _selected,
          lastMove: _lastMove,
          validMoves: _controller.validMoves,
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
      card: AnimatedCardFlip(card: _displayCard, flipToken: _flipToken),
    );
  }

  String _ruleDescription() {
    final skipNotice = _skipNotice;
    if (skipNotice != null) return skipNotice;

    final card = _displayCard;
    if (card == null) return '';
    final text = card.ruleText.isEmpty ? cardSummary(card.name) : card.ruleText;
    return _formatRuleDescription(text);
  }

  String _formatRuleDescription(String text) {
    final lines = text
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList();
    if (lines.isEmpty) return '';

    final buffer = StringBuffer();
    for (var index = 0; index < lines.length; index++) {
      final line = lines[index];
      final lastLine = index == lines.length - 1;
      buffer.write(line);
      if (lastLine) {
        if (!_endsWithSentencePunctuation(line)) buffer.write('.');
      } else if (line.endsWith(',') ||
          line.endsWith(';') ||
          line.endsWith(':') ||
          _endsWithSentencePunctuation(line)) {
        buffer.write(' ');
      } else {
        buffer.write('. ');
      }
    }
    return buffer.toString();
  }

  bool _endsWithSentencePunctuation(String text) {
    return text.endsWith('.') || text.endsWith('!') || text.endsWith('?');
  }

  String _currentPlayer() => _controller.state.isWhiteTurn ? 'White' : 'Black';
  String _previousPlayer() => _controller.state.isWhiteTurn ? 'Black' : 'White';
  String _winner() =>
      _controller.state.winnerIsWhite == true ? 'White' : 'Black';

  void _returnToMainMenu() {
    Navigator.of(context).maybePop();
  }
}
