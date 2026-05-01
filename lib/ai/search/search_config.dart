class SearchConfig {
  final int depth;
  final int beamWidth;
  final int noise;

  const SearchConfig({
    required this.depth,
    required this.beamWidth,
    required this.noise,
  });
}
