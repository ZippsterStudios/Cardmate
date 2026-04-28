import 'tensor.dart';

class ModelPrediction {
  final List<double> policyLogits;
  final double value;

  const ModelPrediction({required this.policyLogits, required this.value});
}

class TrainingExample {
  final Tensor state;
  final List<double> policyTarget;
  final double valueTarget;
  final double policyWeight;

  const TrainingExample({
    required this.state,
    required this.policyTarget,
    required this.valueTarget,
    required this.policyWeight,
  });
}
