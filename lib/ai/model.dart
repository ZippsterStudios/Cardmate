import 'dart:math';

import 'encoder.dart';
import 'move_mapper.dart';
import 'model_types.dart';
import 'tensor.dart';

part 'model_training.dart';

class AiModel {
  final int inputSize;
  final int hiddenSize;
  final int outputSize;
  final List<List<double>> w1;
  final List<double> b1;
  final List<List<double>> policyW;
  final List<double> policyB;
  final List<double> valueW;
  double valueB;

  AiModel._({
    required this.inputSize,
    required this.hiddenSize,
    required this.outputSize,
    required this.w1,
    required this.b1,
    required this.policyW,
    required this.policyB,
    required this.valueW,
    required this.valueB,
  });

  factory AiModel.create({int hiddenSize = 128, int? seed}) {
    final random = Random(seed);
    double weight(int fanIn) => (random.nextDouble() * 2 - 1) / sqrt(fanIn);
    return AiModel._(
      inputSize: encodedGameStateSize,
      hiddenSize: hiddenSize,
      outputSize: moveSpaceSize,
      w1: List.generate(
          hiddenSize,
          (_) => List.generate(
              encodedGameStateSize, (_) => weight(encodedGameStateSize))),
      b1: List.filled(hiddenSize, 0),
      policyW: List.generate(moveSpaceSize,
          (_) => List.generate(hiddenSize, (_) => weight(hiddenSize))),
      policyB: List.filled(moveSpaceSize, 0),
      valueW: List.generate(hiddenSize, (_) => weight(hiddenSize)),
      valueB: 0,
    );
  }

  factory AiModel.fromJson(Map<String, dynamic> json) {
    List<double> doubles(List<dynamic> values) =>
        values.cast<num>().map((v) => v.toDouble()).toList();
    List<List<double>> matrix(List<dynamic> rows) =>
        rows.map((row) => doubles(row)).toList();
    return AiModel._(
      inputSize: json['inputSize'] as int,
      hiddenSize: json['hiddenSize'] as int,
      outputSize: json['outputSize'] as int,
      w1: matrix(json['w1'] as List<dynamic>),
      b1: doubles(json['b1'] as List<dynamic>),
      policyW: matrix(json['policyW'] as List<dynamic>),
      policyB: doubles(json['policyB'] as List<dynamic>),
      valueW: doubles(json['valueW'] as List<dynamic>),
      valueB: (json['valueB'] as num).toDouble(),
    );
  }

  ModelPrediction predict(Tensor input) {
    final hidden = _hidden(this, input);
    final logits = List<double>.filled(outputSize, 0);
    for (var o = 0; o < outputSize; o++) {
      var sum = policyB[o];
      for (var h = 0; h < hiddenSize; h++) {
        sum += policyW[o][h] * hidden[h];
      }
      logits[o] = sum;
    }
    var valueSum = valueB;
    for (var h = 0; h < hiddenSize; h++) {
      valueSum += valueW[h] * hidden[h];
    }
    return ModelPrediction(policyLogits: logits, value: _tanh(valueSum));
  }

  void trainBatch(List<TrainingExample> examples,
      {double learningRate = 0.001}) {
    _trainBatch(this, examples, learningRate);
  }

  Map<String, dynamic> toJson() => {
        'inputSize': inputSize,
        'hiddenSize': hiddenSize,
        'outputSize': outputSize,
        'w1': w1,
        'b1': b1,
        'policyW': policyW,
        'policyB': policyB,
        'valueW': valueW,
        'valueB': valueB,
      };
}
