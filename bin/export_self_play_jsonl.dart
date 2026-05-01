import 'dart:convert';
import 'dart:io';

import 'package:cardmate/ai/checkpoint.dart';
import 'package:cardmate/ai/curriculum.dart';
import 'package:cardmate/ai/model.dart';
import 'package:cardmate/ai/self_play.dart';
import 'package:cardmate/cards/card_draw_config.dart';

Future<void> main(List<String> args) async {
  final options = _ExportOptions.fromArgs(args);
  final model = options.initCheckpoint == null
      ? AiModel.create(hiddenSize: options.hiddenSize, seed: options.seed)
      : AiCheckpoint.load(options.initCheckpoint!);
  final cards = cardsForPhase(options.phase);
  final config = SelfPlayConfig.weighted(
    cardDrawConfig: CardDrawConfig.uniform(cards),
    maxTurns: options.maxTurns,
    temperature: options.temperature,
    seed: options.seed,
  );

  final output = File(options.outPath)..parent.createSync(recursive: true);
  var examples = 0;
  var decidedGames = 0;
  final sink = output.openWrite(mode: FileMode.write, encoding: utf8);
  try {
    for (var gameIndex = 0; gameIndex < options.games; gameIndex++) {
      final game = selfPlay(
        model,
        SelfPlayConfig.weighted(
          cardDrawConfig: config.cardDrawConfig,
          maxTurns: config.maxTurns,
          temperature: config.temperature,
          seed: options.seed + gameIndex,
        ),
      );
      if (game.winnerIsWhite != null) decidedGames++;
      for (final decision in game.decisions) {
        sink.writeln(jsonEncode({
          'state': decision.encodedState,
          'move_index': decision.moveIndex,
          'legal_moves': decision.legalMoveIndexes,
          'value_target': _outcomeFor(
            game.winnerIsWhite,
            decision.playerIsWhite,
          ),
        }));
        examples++;
      }
      if ((gameIndex + 1) % options.reportEvery == 0) {
        stdout.writeln(
          'games=${gameIndex + 1} examples=$examples decided=$decidedGames',
        );
      }
    }
  } finally {
    await sink.close();
  }
  stdout.writeln(
    'wrote $examples examples from ${options.games} games to ${options.outPath}',
  );
}

double _outcomeFor(bool? winnerIsWhite, bool playerIsWhite) {
  if (winnerIsWhite == null) return 0;
  return winnerIsWhite == playerIsWhite ? 1 : -1;
}

class _ExportOptions {
  final String outPath;
  final String? initCheckpoint;
  final CurriculumPhase phase;
  final int games;
  final int hiddenSize;
  final int maxTurns;
  final int seed;
  final int reportEvery;
  final double temperature;

  const _ExportOptions({
    required this.outPath,
    required this.initCheckpoint,
    required this.phase,
    required this.games,
    required this.hiddenSize,
    required this.maxTurns,
    required this.seed,
    required this.reportEvery,
    required this.temperature,
  });

  factory _ExportOptions.fromArgs(List<String> args) {
    final values = _parseArgs(args);
    return _ExportOptions(
      outPath: values['out'] ?? 'python_training/data/self_play.jsonl',
      initCheckpoint: values['init-dart-checkpoint'],
      phase: _phaseFrom(values['phase'] ?? 'full'),
      games: int.parse(values['games'] ?? '1000'),
      hiddenSize: int.parse(values['hidden'] ?? '128'),
      maxTurns: int.parse(values['max-turns'] ?? '160'),
      seed: int.parse(values['seed'] ?? '1'),
      reportEvery: int.parse(values['report-every'] ?? '100'),
      temperature: double.parse(values['temperature'] ?? '1.0'),
    );
  }
}

CurriculumPhase _phaseFrom(String value) {
  return CurriculumPhase.values.firstWhere(
    (phase) => phase.name == value,
    orElse: () => throw ArgumentError('Unknown phase: $value'),
  );
}

Map<String, String> _parseArgs(List<String> args) {
  final values = <String, String>{};
  for (var i = 0; i < args.length; i++) {
    final arg = args[i];
    if (!arg.startsWith('--')) continue;
    if (i + 1 >= args.length || args[i + 1].startsWith('--')) {
      throw ArgumentError('Missing value for $arg');
    }
    values[arg.substring(2)] = args[++i];
  }
  return values;
}
