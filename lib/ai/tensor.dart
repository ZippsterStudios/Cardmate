class Tensor {
  final List<double> values;

  const Tensor(this.values);

  int get length => values.length;

  double operator [](int index) => values[index];
}
