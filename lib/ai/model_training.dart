part of 'model.dart';

void _trainBatch(
  AiModel model,
  List<TrainingExample> examples,
  double learningRate,
) {
  if (examples.isEmpty) return;
  for (final example in examples) {
    _trainOne(model, example, learningRate / examples.length);
  }
}

List<double> _hidden(AiModel model, Tensor input) {
  return List.generate(model.hiddenSize, (h) {
    var sum = model.b1[h];
    for (var i = 0; i < model.inputSize; i++) {
      sum += model.w1[h][i] * input[i];
    }
    return _tanh(sum);
  });
}

void _trainOne(AiModel model, TrainingExample example, double rate) {
  final hidden = _hidden(model, example.state);
  final prediction = model.predict(example.state);
  final policy = _softmax(prediction.policyLogits);
  final dHidden = List<double>.filled(model.hiddenSize, 0);

  for (var o = 0; o < model.outputSize; o++) {
    final dLogit = (policy[o] - example.policyTarget[o]) * example.policyWeight;
    for (var h = 0; h < model.hiddenSize; h++) {
      dHidden[h] += dLogit * model.policyW[o][h];
      model.policyW[o][h] -= rate * dLogit * hidden[h];
    }
    model.policyB[o] -= rate * dLogit;
  }

  final dValue = (prediction.value - example.valueTarget) *
      (1 - prediction.value * prediction.value);
  for (var h = 0; h < model.hiddenSize; h++) {
    dHidden[h] += dValue * model.valueW[h];
    model.valueW[h] -= rate * dValue * hidden[h];
  }
  model.valueB -= rate * dValue;

  for (var h = 0; h < model.hiddenSize; h++) {
    final dPreHidden = dHidden[h] * (1 - hidden[h] * hidden[h]);
    for (var i = 0; i < model.inputSize; i++) {
      model.w1[h][i] -= rate * dPreHidden * example.state[i];
    }
    model.b1[h] -= rate * dPreHidden;
  }
}

List<double> _softmax(List<double> logits) {
  final maxLogit = logits.reduce(max);
  final values = logits.map((value) => exp(value - maxLogit)).toList();
  final total = values.reduce((a, b) => a + b);
  return values.map((value) => value / total).toList();
}

double _tanh(double value) {
  final positive = exp(value);
  final negative = exp(-value);
  return (positive - negative) / (positive + negative);
}
