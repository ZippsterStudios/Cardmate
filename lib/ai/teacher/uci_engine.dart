import 'dart:async';
import 'dart:convert';
import 'dart:io';

class EngineScore {
  final int centipawns;
  final String bestMove;

  const EngineScore({required this.centipawns, required this.bestMove});
}

class UciEngine {
  final String executable;
  final List<String> arguments;
  late final Process _process;
  final _waiters = <_LineWaiter>[];
  StreamSubscription<String>? _subscription;

  UciEngine(this.executable, {this.arguments = const []});

  Future<void> start() async {
    _process = await Process.start(executable, arguments);
    _subscription = _process.stdout
        .transform(utf8.decoder)
        .transform(const LineSplitter())
        .listen(_handleLine);
    _process.stderr.drain<void>();
    _send('uci');
    await _waitFor((line) => line == 'uciok');
    await ready();
  }

  Future<void> ready() async {
    _send('isready');
    await _waitFor((line) => line == 'readyok');
  }

  Future<EngineScore> evaluateFen(String fen, {int depth = 8}) async {
    var latestCp = 0;
    _send('position fen $fen');
    _send('go depth $depth');
    final bestMove = await _waitFor((line) {
      final score = _parseScore(line);
      if (score != null) latestCp = score;
      return line.startsWith('bestmove ');
    });
    return EngineScore(
      centipawns: latestCp,
      bestMove: bestMove.split(RegExp(r'\s+'))[1],
    );
  }

  Future<void> close() async {
    _send('quit');
    await _subscription?.cancel();
    _process.kill();
  }

  void _send(String command) {
    _process.stdin.writeln(command);
  }

  Future<String> _waitFor(bool Function(String line) predicate) {
    final waiter = _LineWaiter(predicate);
    _waiters.add(waiter);
    return waiter.completer.future;
  }

  void _handleLine(String line) {
    for (final waiter in List<_LineWaiter>.from(_waiters)) {
      if (!waiter.predicate(line)) continue;
      _waiters.remove(waiter);
      waiter.completer.complete(line);
    }
  }
}

class _LineWaiter {
  final bool Function(String line) predicate;
  final Completer<String> completer = Completer<String>();

  _LineWaiter(this.predicate);
}

int? _parseScore(String line) {
  final match = RegExp(r'\bscore (cp|mate) (-?\d+)').firstMatch(line);
  if (match == null) return null;
  final value = int.parse(match.group(2)!);
  if (match.group(1) == 'cp') return value;
  final mateScore = 100000 - value.abs() * 1000;
  return value.isNegative ? -mateScore : mateScore;
}
