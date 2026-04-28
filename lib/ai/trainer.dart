import 'dart:io';
import 'dart:isolate';
import 'dart:math';

import '../cards/card_draw_config.dart';
import 'checkpoint.dart';
import 'curriculum.dart';
import 'model.dart';
import 'self_play.dart';
import 'training_config.dart';

class Trainer {
  final AiModel model;
  final TrainerConfig config;

  Trainer({required this.model, required this.config});

  Future<TrainingReport> train() async {
    Directory(config.checkpointDirectory).createSync(recursive: true);
    var gamesPlayed = 0;
    var examplesSeen = 0;
    final checkpoints = <String, String>{};

    for (var iteration = 1; iteration <= config.iterations; iteration++) {
      final games = await _runParallelSelfPlay(iteration);
      gamesPlayed += games.length;

      final examples = examplesFromGames(games)
        ..shuffle(Random(config.seed + iteration));
      examplesSeen += examples.length;
      for (var start = 0; start < examples.length; start += config.batchSize) {
        final end = min(start + config.batchSize, examples.length);
        model.trainBatch(examples.sublist(start, end),
            learningRate: config.learningRate);
      }

      final path = '${config.checkpointDirectory}/iteration_$iteration.json';
      AiCheckpoint.save(model, path);
      _recordDifficultyCheckpoint(iteration, path, checkpoints);
    }

    return TrainingReport(
      iterations: config.iterations,
      gamesPlayed: gamesPlayed,
      examplesSeen: examplesSeen,
      difficultyCheckpoints: checkpoints,
    );
  }

  Future<List<SelfPlayGame>> _runParallelSelfPlay(int iteration) async {
    final workers = min(config.parallelGames, config.gamesPerIteration);
    final base = config.gamesPerIteration ~/ workers;
    final remainder = config.gamesPerIteration % workers;
    final snapshot = model.toJson();

    final futures = List.generate(workers, (worker) {
      final count = base + (worker < remainder ? 1 : 0);
      return Isolate.run(() {
        return _selfPlayWorker(SelfPlayWorkerRequest(
          modelJson: snapshot,
          games: count,
          config: config,
          seed: config.seed + iteration * 1000 + worker,
        ));
      });
    });

    final results = await Future.wait(futures);
    return results.expand((games) => games).toList();
  }

  void _recordDifficultyCheckpoint(
    int iteration,
    String path,
    Map<String, String> checkpoints,
  ) {
    final easyAt = max(1, (config.iterations * 0.25).ceil());
    final mediumAt = max(1, (config.iterations * 0.60).ceil());
    if (iteration == easyAt) checkpoints['easy'] = path;
    if (iteration == mediumAt) checkpoints['medium'] = path;
    if (iteration == config.iterations) checkpoints['hard'] = path;
  }
}

List<SelfPlayGame> _selfPlayWorker(SelfPlayWorkerRequest request) {
  final model = AiModel.fromJson(request.modelJson);
  final drawConfig = request.config.cardDrawConfig ??
      CardDrawConfig.uniform(cardsForPhase(request.config.phase));
  return List.generate(request.games, (index) {
    return selfPlay(
      model,
      SelfPlayConfig.weighted(
        cardDrawConfig: drawConfig,
        maxTurns: request.config.maxTurns,
        temperature: request.config.temperature,
        seed: request.seed + index,
      ),
    );
  });
}
