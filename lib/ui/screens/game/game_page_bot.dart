part of 'game_page.dart';

extension _GamePageBot on _GamePageState {
  Future<void> _loadBot() async {
    final bot = await BlackBot.load();
    if (!mounted) return;
    _update(() {
      _blackBot = bot;
    });
  }

  Future<void> _runBotIfNeeded() async {
    if (_controller.state.isWhiteTurn ||
        _controller.state.isGameOver ||
        _botThinking) {
      return;
    }

    final token = _gameToken;
    _update(() {
      _botThinking = true;
      _selected = null;
      _message = 'Black is drawing';
    });

    await Future<void>.delayed(const Duration(milliseconds: 650));
    if (!_isCurrentBotTurn(token)) return;

    final card = _controller.drawCard();
    _update(() {
      _displayCard = card;
      _flipToken++;
      _message = _controller.awaitingDraw
          ? 'Black had no legal move'
          : 'Black drew ${card.name}';
    });

    await Future<void>.delayed(const Duration(milliseconds: 1750));
    while (_isCurrentBotTurn(token) && !_controller.awaitingDraw) {
      final result = _controller.playMove(
        _blackBot.chooseMove(_controller.state, _controller.validMoves),
      );
      if (result.move != null && !result.gameOver) {
        await _promotePawnIfNeeded(result.move!, human: false);
      }
      _update(() {
        if (result.move != null) _recordMove(result.move!);
        _message = result.gameOver
            ? '${_winner()} wins by king capture'
            : result.extraMoveGranted
                ? 'Black earned another move'
                : 'Black played. White to move';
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
        token == _gameToken &&
        !_controller.state.isWhiteTurn &&
        !_controller.state.isGameOver;
  }
}
