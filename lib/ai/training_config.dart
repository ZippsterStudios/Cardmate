import '../cards/card_draw_config.dart';
import 'curriculum.dart';

class TrainerConfig {
  final int iterations;
  final int gamesPerIteration;
  final int parallelGames;
  final int batchSize;
  final double learningRate;
  final String checkpointDirectory;
  final CurriculumPhase phase;
  final CardDrawConfig? cardDrawConfig;
  final double temperature;
  final int maxTurns;
  final int seed;

  const TrainerConfig({
    this.iterations = 10,
    this.gamesPerIteration = 8,
    this.parallelGames = 4,
    this.batchSize = 32,
    this.learningRate = 0.001,
    this.checkpointDirectory = 'checkpoints',
    this.phase = CurriculumPhase.full,
    this.cardDrawConfig,
    this.temperature = 1.0,
    this.maxTurns = 160,
    this.seed = 1,
  });
}

class TrainingReport {
  final int iterations;
  final int gamesPlayed;
  final int examplesSeen;
  final Map<String, String> difficultyCheckpoints;

  const TrainingReport({
    required this.iterations,
    required this.gamesPlayed,
    required this.examplesSeen,
    required this.difficultyCheckpoints,
  });
}

class SelfPlayWorkerRequest {
  final Map<String, dynamic> modelJson;
  final int games;
  final TrainerConfig config;
  final int seed;

  const SelfPlayWorkerRequest({
    required this.modelJson,
    required this.games,
    required this.config,
    required this.seed,
  });
}
