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
    _message = 'White to move';
    _lastMove = null;
    _capturedWhite.clear();
    _capturedBlack.clear();
    _moveLog.clear();
    _botThinking = false;
    _autoDrawing = false;
    _flipToken++;
    _scheduleHumanAutoDraw();
  }

  void _drawCard() {
    if (!_canHumanAct()) return;
    final card = _controller.drawCard();
    _update(() {
      _displayCard = card;
      _selected = null;
      _flipToken++;
      _message = _controller.awaitingDraw
          ? '${_previousPlayer()} had no move'
          : '${_currentPlayer()} drew ${card.name}';
    });
    _runBotIfNeeded();
  }

  void _tapSquare(Position position) {
    if (_controller.awaitingDraw ||
        _controller.state.isGameOver ||
        !_controller.state.isWhiteTurn ||
        _botThinking) {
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
    _runBotIfNeeded();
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
        _controller.state.isWhiteTurn &&
        !_controller.state.isGameOver &&
        !_botThinking;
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
