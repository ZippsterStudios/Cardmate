import 'dart:io';

import 'package:cardmate/cards/card_draw_config.dart';
import 'package:cardmate/ai/model.dart';
import 'package:cardmate/ai/self_play.dart';
import 'package:cardmate/ai/trainer.dart';
import 'package:cardmate/ai/curriculum.dart';
import 'package:cardmate/ai/training_config.dart';
import 'package:cardmate/cards/card_definitions.dart';
import 'package:test/test.dart';

void main() {
  test('self-play creates trainable examples from one shared model', () {
    final model = AiModel.create(hiddenSize: 8, seed: 1);
    final game = selfPlay(
      model,
      SelfPlayConfig(
        cards: [Cards.standardTurn],
        maxTurns: 4,
        temperature: 1,
        seed: 2,
      ),
    );

    final examples = examplesFromGames([game]);
    expect(game.decisions, isNotEmpty);
    expect(examples, hasLength(game.decisions.length));
  });

  test('trainer runs parallel self-play and saves difficulty checkpoints',
      () async {
    final directory = Directory.systemTemp.createTempSync('cardmate_ai_test_');
    final model = AiModel.create(hiddenSize: 8, seed: 3);
    final trainer = Trainer(
      model: model,
      config: TrainerConfig(
        iterations: 1,
        gamesPerIteration: 2,
        parallelGames: 2,
        batchSize: 4,
        maxTurns: 4,
        checkpointDirectory: directory.path,
        phase: CurriculumPhase.simple,
        seed: 4,
      ),
    );

    final report = await trainer.train();

    expect(report.gamesPlayed, 2);
    expect(report.examplesSeen, greaterThan(0));
    expect(File(report.difficultyCheckpoints['hard']!).existsSync(), isTrue);
    directory.deleteSync(recursive: true);
  });

  test(
      'trainer accepts weighted card draw config instead of curriculum defaults',
      () async {
    final directory =
        Directory.systemTemp.createTempSync('cardmate_ai_weighted_');
    final model = AiModel.create(hiddenSize: 8, seed: 5);
    final trainer = Trainer(
      model: model,
      config: TrainerConfig(
        iterations: 1,
        gamesPerIteration: 1,
        parallelGames: 1,
        batchSize: 4,
        maxTurns: 2,
        checkpointDirectory: directory.path,
        cardDrawConfig: CardDrawConfig([
          CardDrawWeight(card: Cards.standardTurn, weight: 0),
          CardDrawWeight(card: Cards.pawnOnly, weight: 1),
        ]),
        seed: 6,
      ),
    );

    final report = await trainer.train();

    expect(report.gamesPlayed, 1);
    expect(report.examplesSeen, greaterThan(0));
    directory.deleteSync(recursive: true);
  });
}
