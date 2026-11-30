import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_flutter_app/features/chinchiro/application/chinchiro_controller.dart';
import 'package:my_flutter_app/features/chinchiro/domain/roll_kind.dart';

/// 決めた目を順番に返す乱数（nextInt(6)+1 で目になるよう 0..5 を渡す）。
class _FakeRandom implements Random {
  _FakeRandom(this.values);
  final List<int> values;
  var _i = 0;

  @override
  int nextInt(int max) => values[_i++ % values.length] - 1;

  @override
  bool nextBool() => false;

  @override
  double nextDouble() => 0;
}

ProviderContainer _container(List<int> dice) => ProviderContainer(
      overrides: [randomProvider.overrideWithValue(_FakeRandom(dice))],
    );

void main() {
  test('人数が2〜6人でなければ登録できない', () {
    final c = _container([1, 1]);
    addTearDown(c.dispose);
    final ctrl = c.read(chinchiroControllerProvider.notifier);
    expect(ctrl.setPlayers(['A']), isFalse);
    expect(ctrl.setPlayers(['A', 'B', 'C', 'D', 'E', 'F', 'G']), isFalse);
    expect(ctrl.setPlayers(['A', '  ', 'B']), isTrue);
    expect(c.read(chinchiroControllerProvider).players.length, 2);
  });

  test('振ると現在のプレイヤーに記録され、次へで交代する', () {
    final c = _container([4, 4, 3, 5]);
    addTearDown(c.dispose);
    final ctrl = c.read(chinchiroControllerProvider.notifier);
    ctrl.setPlayers(['A', 'B']);

    final r1 = ctrl.roll()!;
    expect(r1.kind, RollKind.zorome);
    expect(c.read(chinchiroControllerProvider).players[0].history.length, 1);

    ctrl.nextPlayer();
    final s = c.read(chinchiroControllerProvider);
    expect(s.currentPlayer!.name, 'B');
    expect(s.lastResult, isNull);

    expect(ctrl.roll()!.kind, RollKind.even);
    ctrl.nextPlayer();
    expect(c.read(chinchiroControllerProvider).currentPlayer!.name, 'A');
  });

  test('restartで記録だけ消え、メンバーは残る', () {
    final c = _container([1, 2]);
    addTearDown(c.dispose);
    final ctrl = c.read(chinchiroControllerProvider.notifier);
    ctrl.setPlayers(['A', 'B']);
    ctrl.roll();
    ctrl.restart();
    final s = c.read(chinchiroControllerProvider);
    expect(s.players.length, 2);
    expect(s.players[0].history, isEmpty);
  });
}
