import 'package:cardmate/ai/curriculum.dart';
import 'package:cardmate/ai/model.dart';
import 'package:cardmate/ai/trainer.dart';
import 'package:cardmate/ai/training_config.dart';
import 'package:cardmate/cards/card_definitions.dart';
import 'package:cardmate/cards/card_draw_config.dart';

Future<void> main() async {
  final model = AiModel.create(hiddenSize: 16, seed: 7);
  final trainer = Trainer(
    model: model,
    config: TrainerConfig(
      iterations: 1,
      gamesPerIteration: 2,
      parallelGames: 2,
      batchSize: 8,
      learningRate: 0.0005,
      checkpointDirectory: 'checkpoints/ai_demo',
      phase: CurriculumPhase.simple,
      cardDrawConfig: CardDrawConfig([
        CardDrawWeight(card: Cards.standardTurn, weight: 4),
        CardDrawWeight(card: Cards.ruthlessFreedom, weight: 1),
        CardDrawWeight(card: Cards.pacifist, weight: 1),
      ]),
      temperature: 1.2,
      maxTurns: 8,
      seed: 42,
    ),
  );

  final report = await trainer.train();
  print('Games played: ${report.gamesPlayed}');
  print('Examples seen: ${report.examplesSeen}');
  print('Checkpoints: ${report.difficultyCheckpoints}');
}
