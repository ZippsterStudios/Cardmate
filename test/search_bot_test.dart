import 'package:cardmate/ai/search/cardmate_search_bot.dart';
import 'package:cardmate/ai/search/position_evaluator.dart';
import 'package:cardmate/ai/search/search_config.dart';
import 'package:cardmate/cards/card_definitions.dart';
import 'package:cardmate/game/move_pipeline.dart';
import 'package:cardmate/models/piece.dart';
import 'package:test/test.dart';

import 'helpers.dart';

void main() {
  test('search bot immediately captures the opposing king', () {
    final state = stateWith(
      isWhiteTurn: false,
      board: boardWith([
        piece(PieceType.king, false, 0, 7),
        piece(PieceType.queen, false, 4, 1),
        piece(PieceType.king, true, 4, 0),
      ]),
    );
    final bot = CardmateSearchBot(
      config: const SearchConfig(depth: 2, beamWidth: 12, noise: 0),
    );

    final move = bot.chooseMove(state, generateValidMoves(state));

    expect(move.toString(), contains('e1'));
    expect(move.capturedPiece?.type, PieceType.king);
  });

  test('position evaluator values material advantage', () {
    final evaluator = PositionEvaluator();
    final upQueen = stateWith(
      board: boardWith([
        piece(PieceType.king, true, 0, 0),
        piece(PieceType.queen, true, 3, 3),
        piece(PieceType.king, false, 7, 7),
      ]),
      card: Cards.standardTurn,
    );
    final downQueen = stateWith(
      board: boardWith([
        piece(PieceType.king, true, 0, 0),
        piece(PieceType.king, false, 7, 7),
        piece(PieceType.queen, false, 3, 3),
      ]),
      card: Cards.standardTurn,
    );

    expect(
      evaluator.evaluate(upQueen, true),
      greaterThan(evaluator.evaluate(downQueen, true)),
    );
  });
}
