import 'dart:convert';
import 'dart:io';

import 'package:cardmate/ai/curriculum.dart';
import 'package:cardmate/ai/teacher/engine_teacher.dart';
import 'package:cardmate/ai/teacher/teacher_game_exporter.dart';
import 'package:cardmate/ai/teacher/uci_engine.dart';

Future<void> main(List<String> args) async {
  final options = _Options.fromArgs(args);
  final engine = UciEngine(options.enginePath);
  await engine.start();
  final teacher = EngineTeacher(engine: engine, depth: options.depth);
  final output = File(options.outPath)..parent.createSync(recursive: true);
  final sink = output.openWrite(mode: FileMode.write, encoding: utf8);
  try {
    await writeTeacherGames(options.exportConfig, teacher, sink);
  } finally {
    await sink.close();
    await engine.close();
  }
  stdout.writeln('wrote teacher examples to ${options.outPath}');
}

class _Options {
  final String enginePath;
  final String outPath;
  final CurriculumPhase phase;
  final int games;
  final int maxTurns;
  final int depth;
  final int seed;
  final int reportEvery;

  const _Options({
    required this.enginePath,
    required this.outPath,
    required this.phase,
    required this.games,
    required this.maxTurns,
    required this.depth,
    required this.seed,
    required this.reportEvery,
  });

  TeacherExportConfig get exportConfig {
    return TeacherExportConfig(
      phase: phase,
      games: games,
      maxTurns: maxTurns,
      seed: seed,
      reportEvery: reportEvery,
    );
  }

  factory _Options.fromArgs(List<String> args) {
    final values = _parseArgs(args);
    return _Options(
      enginePath: values['engine'] ?? 'stockfish',
      outPath: values['out'] ?? 'python_training/data/engine_teacher.jsonl',
      phase: _phaseFrom(values['phase'] ?? 'full'),
      games: int.parse(values['games'] ?? '50'),
      maxTurns: int.parse(values['max-turns'] ?? '80'),
      depth: int.parse(values['depth'] ?? '8'),
      seed: int.parse(values['seed'] ?? '1'),
      reportEvery: int.parse(values['report-every'] ?? '10'),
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
