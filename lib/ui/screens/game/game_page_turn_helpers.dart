part of 'game_page.dart';

extension _GamePageTurnHelpers on _GamePageState {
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
