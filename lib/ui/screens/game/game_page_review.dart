part of 'game_page.dart';

extension _GamePageReview on _GamePageState {
  GameHistoryEntry? get _reviewEntry {
    final index = _reviewIndex;
    if (index == null || index < 0 || index >= _history.length) return null;
    return _history[index];
  }

  String? _playbackLabel() {
    if (!_controller.state.isGameOver || _history.isEmpty) return null;
    final index = _reviewIndex ?? _history.length - 1;
    final entry = _history[index];
    return '${index + 1}/${_history.length}  ${entry.detail}';
  }

  bool get _canPlaybackPrevious {
    return _controller.state.isGameOver &&
        (_reviewIndex ?? _history.length) > 0;
  }

  bool get _canPlaybackNext {
    if (!_controller.state.isGameOver || _history.isEmpty) return false;
    return (_reviewIndex ?? _history.length - 1) < _history.length - 1;
  }

  void _recordMove(
    Move move, {
    required String player,
    required int turnNumber,
    required game_card.Card card,
    required Board before,
  }) {
    _lastMove = move;
    final captured = move.capturedPiece;
    if (captured != null) {
      captured.isWhite
          ? _capturedWhite.add(captured)
          : _capturedBlack.add(captured);
    }
    _moveLog.insert(0, '${move.piece.isWhite ? 'White' : 'Black'}  $move');
    if (_moveLog.length > 6) _moveLog.removeLast();
    _history.add(GameHistoryEntry(
      turnNumber: turnNumber,
      player: player,
      card: card,
      move: move,
      boardBefore: before,
      boardAfter: copyBoard(_controller.state.board),
      note: 'Move played',
    ));
  }

  void _recordSkippedTurn({
    required String player,
    required int turnNumber,
    required game_card.Card card,
    required Board before,
  }) {
    _history.add(GameHistoryEntry(
      turnNumber: turnNumber,
      player: player,
      card: card,
      move: null,
      boardBefore: before,
      boardAfter: copyBoard(_controller.state.board),
      note: 'No legal move',
    ));
  }

  void _enterReviewIfGameOver() {
    if (_controller.state.isGameOver && _history.isNotEmpty) {
      _reviewIndex = _history.length - 1;
      _selected = null;
    }
  }

  void _playbackPrevious() {
    if (!_canPlaybackPrevious) return;
    _update(() => _reviewIndex = (_reviewIndex ?? _history.length) - 1);
  }

  void _playbackNext() {
    if (!_canPlaybackNext) return;
    _update(() => _reviewIndex = (_reviewIndex ?? _history.length - 1) + 1);
  }
}
