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
    _reviewIndex = null;
    _capturedWhite.clear();
    _capturedBlack.clear();
    _moveLog.clear();
    _history.clear();
    _botThinking = false;
    _autoDrawing = false;
    _awaitingSkipAcknowledgement = false;
    _flipToken++;
    _scheduleHumanAutoDraw();
  }

  void _drawCard() {
    if (!_canHumanAct()) return;
    final player = _currentPlayer();
    final turnNumber = _controller.state.turnNumber;
    final before = copyBoard(_controller.state.board);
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
      if (skipped) {
        _recordSkippedTurn(
          player: player,
          turnNumber: turnNumber,
          card: card,
          before: before,
        );
      }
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
    final player = _currentPlayer();
    final turnNumber = _controller.state.turnNumber;
    final card = _controller.state.activeCard;
    final before = copyBoard(_controller.state.board);
    final result = _controller.playMove(move);
    if (result.move != null && !result.gameOver) {
      await _promotePawnIfNeeded(result.move!, human: true);
    }
    _update(() {
      _recordMove(
        result.move ?? move,
        player: player,
        turnNumber: turnNumber,
        card: card,
        before: before,
      );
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
      _enterReviewIfGameOver();
    });
    if (_usesComputerOpponent) {
      _runBotIfNeeded();
    } else if (_controller.awaitingDraw && !_controller.state.isGameOver) {
      _scheduleHumanAutoDraw();
    }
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
}
