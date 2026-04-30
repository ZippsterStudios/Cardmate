import 'package:cardmate/cards/card.dart';
import 'package:cardmate/game/game_state.dart';
import 'package:cardmate/game/move_pipeline.dart';
import 'package:cardmate/models/move.dart';
import 'package:cardmate/models/piece.dart';
import 'package:cardmate/models/position.dart';
import 'package:cardmate/move_generation/movement_profile.dart';
import 'package:cardmate/rules/base_rule.dart';
import 'package:test/test.dart';

import 'helpers.dart';

void main() {
  group('movement modifiers', () {
    test('sliding pieces can hop over blockers when a card enables it', () {
      final state = stateWith(
        card: _cardWith(_HopRule()),
        board: boardWith([
          piece(PieceType.rook, true, 3, 3),
          piece(PieceType.pawn, true, 3, 4),
          piece(PieceType.pawn, false, 3, 5),
        ]),
      );

      final moves = generateValidMoves(state);

      expect(hasMove(moves, 'd4', 'd5'), isFalse);
      expect(hasMove(moves, 'd4', 'd6', capture: true), isTrue);
      expect(hasMove(moves, 'd4', 'd7'), isTrue);
    });

    test('a move can land on one square and capture on another', () {
      final state = stateWith(
        card: _cardWith(
          _RemoteCaptureRule(
            const RemoteCapturePattern(offsetFromLanding: Position(0, 1)),
          ),
        ),
        board: boardWith([
          piece(PieceType.rook, true, 3, 3),
          piece(PieceType.pawn, false, 3, 5),
        ]),
      );

      final move = generateValidMoves(state).singleWhere((move) {
        return move.from.toString() == 'd4' &&
            move.to.toString() == 'd5' &&
            move.capturedPosition?.toString() == 'd6';
      });

      expect(move.isCapture, isTrue);
      state.board.applyMove(move);
      expect(state.board.pieceAt(const Position(3, 4))?.type, PieceType.rook);
      expect(state.board.pieceAt(const Position(3, 5)), isNull);
    });
  });
}

Card _cardWith(Rule rule) {
  return Card(name: 'Future Rule', rules: [rule]);
}

class _HopRule extends Rule implements MovementModifierRule {
  @override
  List<Move> apply(List<Move> moves, GameState state) => moves;

  @override
  MovementProfile applyMovementProfile(
    MovementProfile profile,
    GameState state,
  ) {
    return profile.copyWith(
      allPieces: profile.allPieces.merge(
        const PieceMovementModifier(canHopOverPieces: true),
      ),
    );
  }
}

class _RemoteCaptureRule extends Rule implements MovementModifierRule {
  final RemoteCapturePattern pattern;

  _RemoteCaptureRule(this.pattern);

  @override
  List<Move> apply(List<Move> moves, GameState state) => moves;

  @override
  MovementProfile applyMovementProfile(
    MovementProfile profile,
    GameState state,
  ) {
    return profile.copyWith(
      allPieces: profile.allPieces.merge(
        PieceMovementModifier(remoteCaptures: [pattern]),
      ),
    );
  }
}
