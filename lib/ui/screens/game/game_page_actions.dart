part of 'game_page.dart';

extension _GamePageActions on _GamePageState {
  void _startNewGame() {
    _gameToken++;
    _controller = InteractiveGameController(
      state: GameState(
        board: Board.standard(),
        isWhiteTurn: true,
        turnNumber: 1,
        activeCard: Cards.standardTurn,
      ),
      deck: CardDeck.weighted(
        CardDrawConfig.uniform(Cards.sampleDeck),
        random: Random(),
      ),
    );
    _selected = null;
    _displayCard = null;
    _skipNotice = null;
    _message = 'White to move';
    _lastMove = null;
    _capturedWhite.clear();
    _capturedBlack.clear();
    _moveLog.clear();
    _botThinking = false;
    _autoDrawing = false;
    _awaitingSkipAcknowledgement = false;
    _flipToken++;
    _scheduleHumanAutoDraw();
  }

  void _drawCard() {
    if (!_canHumanAct()) return;
    final player = _currentPlayer();
    final card = _controller.drawCard();
    final skipped = _controller.awaitingDraw;
    _update(() {
      _displayCard = card;
      _selected = null;
      _skipNotice = skipped ? _skippedTurnExplanation(player, card) : null;
      _awaitingSkipAcknowledgement = skipped;
      _flipToken++;
      _message =
          skipped ? _skippedTurnMessage(player) : '$player drew ${card.name}';
    });
    if (skipped) {
      return;
    }
    if (_usesComputerOpponent) {
      _runBotIfNeeded();
    } else if (_controller.awaitingDraw && !_controller.state.isGameOver) {
      _scheduleHumanAutoDraw();
    }
  }

  void _tapSquare(Position position) {
    if (_controller.awaitingDraw ||
        _controller.state.isGameOver ||
        !_canHumanMove()) {
      return;
    }

    final selected = _selected;
    if (selected != null) {
      final move = _controller.moveTo(selected, position);
      if (move != null) {
        _playMove(move);
        return;
      }
    }

    final moves = _controller.movesFrom(position);
    _update(() {
      _selected = moves.isEmpty ? null : position;
    });
  }

  Future<void> _playMove(Move move) async {
    final result = _controller.playMove(move);
    _update(() {
      _recordMove(result.move ?? move);
      _selected = null;
      _skipNotice = null;
      _awaitingSkipAcknowledgement = false;
      if (result.gameOver) {
        _message = '${_winner()} wins by king capture';
      } else if (result.extraMoveGranted) {
        _message = '${_currentPlayer()} earned another move';
      } else {
        _displayCard = null;
        _message = '${_currentPlayer()} to move';
      }
    });
    if (result.move != null && !result.gameOver) {
      await _promotePawnIfNeeded(result.move!, human: true);
    }
    if (_usesComputerOpponent) {
      _runBotIfNeeded();
    } else if (_controller.awaitingDraw && !_controller.state.isGameOver) {
      _scheduleHumanAutoDraw();
    }
  }

  void _recordMove(Move move) {
    _lastMove = move;
    final captured = move.capturedPiece;
    if (captured != null) {
      captured.isWhite
          ? _capturedWhite.add(captured)
          : _capturedBlack.add(captured);
    }
    _moveLog.insert(0, '${move.piece.isWhite ? 'White' : 'Black'}  $move');
    if (_moveLog.length > 6) _moveLog.removeLast();
  }

  bool _canHumanAct() {
    return _controller.awaitingDraw &&
        !_controller.state.isGameOver &&
        !_botThinking &&
        !_awaitingSkipAcknowledgement &&
        (!_usesComputerOpponent || _controller.state.isWhiteTurn);
  }

  bool _canHumanMove() {
    return !_botThinking &&
        !_awaitingSkipAcknowledgement &&
        (!_usesComputerOpponent || _controller.state.isWhiteTurn);
  }

  void _scheduleHumanAutoDraw() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _autoDrawForHuman();
    });
  }

  Future<void> _autoDrawForHuman() async {
    if (_autoDrawing || !_canHumanAct()) return;
    final token = _gameToken;
    _autoDrawing = true;
    await Future<void>.delayed(const Duration(milliseconds: 520));
    if (!mounted || token != _gameToken) {
      _autoDrawing = false;
      return;
    }
    if (_canHumanAct()) _drawCard();
    _autoDrawing = false;
  }

  void _acknowledgeSkippedTurn() {
    if (!_awaitingSkipAcknowledgement || _controller.state.isGameOver) return;
    _update(() {
      _awaitingSkipAcknowledgement = false;
      _skipNotice = null;
    });
    if (_usesComputerOpponent && !_controller.state.isWhiteTurn) {
      _runBotIfNeeded();
    } else {
      _scheduleHumanAutoDraw();
    }
  }

  String _skippedTurnMessage(String player) {
    return "$player can't move. Press OK to skip turn.";
  }

  String _skippedTurnExplanation(String player, game_card.Card card) {
    return "$player can't move with ${card.name}. No legal moves match this "
        "card's rule on the current board, so the turn is skipped.";
  }

  Future<void> _promotePawnIfNeeded(
    Move move, {
    required bool human,
  }) async {
    if (!_isPromotionMove(move)) return;
    final type = human
        ? await showDialog<PieceType>(
            context: context,
            barrierDismissible: false,
            builder: (_) => const PromotionDialog(),
          )
        : PieceType.queen;
    if (!mounted || type == null) return;
    _controller.promotePawn(move.to, type);
    _update(() {
      _message =
          human ? 'Pawn promoted to ${type.name}' : 'Black promoted a pawn';
    });
  }

  bool _isPromotionMove(Move move) {
    return move.piece.type == PieceType.pawn &&
        (move.to.y == 0 || move.to.y == 7);
  }
}
