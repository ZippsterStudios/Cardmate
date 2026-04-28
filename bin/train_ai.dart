import 'dart:io';

import 'package:cardmate/ai/curriculum.dart';
import 'package:cardmate/ai/model.dart';
import 'package:cardmate/ai/trainer.dart';
import 'package:cardmate/ai/training_config.dart';

Future<void> main(List<String> args) async {
  final options = _TrainingOptions.fromArgs(args);
  final model =
      AiModel.create(hiddenSize: options.hiddenSize, seed: options.seed);
  final trainer = Trainer(
    model: model,
    config: TrainerConfig(
      iterations: options.iterations,
      gamesPerIteration: options.gamesPerIteration,
      parallelGames: options.parallelGames,
      batchSize: options.batchSize,
      learningRate: options.learningRate,
      checkpointDirectory: options.checkpointDirectory,
      phase: CurriculumPhase.full,
      temperature: options.temperature,
      maxTurns: options.maxTurns,
      seed: options.seed,
    ),
  );

  final report = await trainer.train();
  print('Training complete');
  print('Games played: ${report.gamesPlayed}');
  print('Examples seen: ${report.examplesSeen}');
  print('Checkpoints: ${report.difficultyCheckpoints}');
}

class _TrainingOptions {
  final int iterations;
  final int gamesPerIteration;
  final int parallelGames;
  final int batchSize;
  final int hiddenSize;
  final int maxTurns;
  final int seed;
  final double learningRate;
  final double temperature;
  final String checkpointDirectory;

  const _TrainingOptions({
    required this.iterations,
    required this.gamesPerIteration,
    required this.parallelGames,
    required this.batchSize,
    required this.hiddenSize,
    required this.maxTurns,
    required this.seed,
    required this.learningRate,
    required this.temperature,
    required this.checkpointDirectory,
  });

  factory _TrainingOptions.fromArgs(List<String> args) {
    final values = _parseArgs(args);
    final cores = Platform.numberOfProcessors;
    return _TrainingOptions(
      iterations: int.parse(values['iterations'] ?? '5'),
      gamesPerIteration: int.parse(values['games'] ?? '8'),
      parallelGames:
          int.parse(values['parallel'] ?? (cores > 4 ? '4' : '$cores')),
      batchSize: int.parse(values['batch'] ?? '16'),
      hiddenSize: int.parse(values['hidden'] ?? '16'),
      maxTurns: int.parse(values['max-turns'] ?? '24'),
      seed: int.parse(values['seed'] ?? '1001'),
      learningRate: double.parse(values['learning-rate'] ?? '0.0005'),
      temperature: double.parse(values['temperature'] ?? '1.1'),
      checkpointDirectory: values['out'] ?? 'checkpoints/full_training',
    );
  }
}

Map<String, String> _parseArgs(List<String> args) {
  final values = <String, String>{};
  for (var i = 0; i < args.length; i++) {
    final arg = args[i];
    if (!arg.startsWith('--')) continue;
    final key = arg.substring(2);
    if (i + 1 >= args.length || args[i + 1].startsWith('--')) {
      throw ArgumentError('Missing value for --$key');
    }
    values[key] = args[++i];
  }
  return values;
}
