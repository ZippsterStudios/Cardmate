class Position {
  final int x;
  final int y;

  const Position(this.x, this.y);

  bool get isValid => x >= 0 && x < 8 && y >= 0 && y < 8;

  int distanceX(Position other) => (x - other.x).abs();
  int distanceY(Position other) => (y - other.y).abs();

  @override
  bool operator ==(Object other) {
    return other is Position && other.x == x && other.y == y;
  }

  @override
  int get hashCode => Object.hash(x, y);

  @override
  String toString() {
    const files = 'abcdefgh';
    return '${files[x]}${y + 1}';
  }
}
