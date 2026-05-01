import 'board.dart';
import 'piece.dart';

Board copyBoard(Board source) {
  return Board(List.generate(8, (y) {
    return List<Piece?>.generate(8, (x) => source.grid[y][x]?.copy());
  }));
}
