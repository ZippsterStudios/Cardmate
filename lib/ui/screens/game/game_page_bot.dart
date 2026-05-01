part of 'game_page.dart';

extension _GamePageBot on _GamePageState {
  Future<void> _loadBot() async {
    if (!_usesComputerOpponent) return;
    final bot = await BlackBot.load(difficulty: widget.botDifficulty);
    if (!mounted) return;
    _update(() {
      _blackBot = bot;
    });
  }

  Future<void> _runBotIfNeeded() async {
    if (!_usesComputerOpponent ||
        _controller.state.isWhiteTurn ||
        _controller.state.isGameOver ||
        _botThinking) {
      return;
    }

    final token = _gameToken;
    _update(() {
      _botThinking = true;
      _selected = null;
      _skipNotice = null;
      _awaitingSkipAcknowledgement = false;
      _displayCard = null;
      _message = 'Black is drawing';
    });

    await Future<void>.delayed(const Duration(milliseconds: 650));
    if (!_isCurrentBotTurn(token)) return;

    final player = _currentPlayer();
    final turnNumber = _controller.state.turnNumber;
    final before = copyBoard(_controller.state.board);
    final card = _controller.drawCard();
    final skipped = _controller.awaitingDraw;
    _update(() {
      _displayCard = card;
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
      _update(() {
        _botThinking = false;
      });
      return;
    }

    await Future<void>.delayed(const Duration(milliseconds: 1750));
    while (_isCurrentBotTurn(token) && !_controller.awaitingDraw) {
      final player = _currentPlayer();
      final turnNumber = _controller.state.turnNumber;
      final card = _controller.state.activeCard;
      final before = copyBoard(_controller.state.board);
      final result = _controller.playMove(
        _blackBot.chooseMove(_controller.state, _controller.validMoves),
      );
      if (result.move != null && !result.gameOver) {
        await _promotePawnIfNeeded(result.move!, human: false);
      }
      _update(() {
        if (result.move != null) {
          _recordMove(
            result.move!,
            player: player,
            turnNumber: turnNumber,
            card: card,
            before: before,
          );
        }
        _message = result.gameOver
            ? '${_winner()} wins by king capture'
            : result.extraMoveGranted
                ? 'Black earned another move'
                : 'Black played. White to move';
        _enterReviewIfGameOver();
      });
      if (result.turnEnded || result.gameOver) break;
      await Future<void>.delayed(const Duration(milliseconds: 900));
    }

    if (!mounted || token != _gameToken) return;
    _update(() {
      _botThinking = false;
    });
    if (_controller.state.isWhiteTurn && !_controller.state.isGameOver) {
      _scheduleHumanAutoDraw();
    }
  }

  bool _isCurrentBotTurn(int token) {
    return mounted &&
        _usesComputerOpponent &&
        token == _gameToken &&
        !_controller.state.isWhiteTurn &&
        !_controller.state.isGameOver;
  }
}
