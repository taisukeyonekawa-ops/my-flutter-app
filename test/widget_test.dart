import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:my_flutter_app/app/app.dart';
import 'package:my_flutter_app/features/chinchiro/application/chinchiro_controller.dart';
import 'package:my_flutter_app/features/chinchiro/application/screen_awake.dart';

/// 画面スリープ防止の呼び出しを記録するだけの偽物。
class _FakeAwake extends ScreenAwake {
  var enabled = false;

  @override
  Future<void> enable() async => enabled = true;

  @override
  Future<void> disable() async => enabled = false;
}

/// 出目を固定する乱数。nextInt(6)+1 が 4,4,3,5 の順になる。
class _FakeRandom implements Random {
  final _values = [4, 4, 3, 5];
  var _i = 0;

  @override
  int nextInt(int max) => _values[_i++ % _values.length] - 1;

  @override
  bool nextBool() => false;

  @override
  double nextDouble() => 0;
}

void main() {
  testWidgets('登録→振る→次の人へ→おひらきまで通しで動く', (tester) async {
    final awake = _FakeAwake();
    await tester.pumpWidget(ProviderScope(
      overrides: [
        randomProvider.overrideWithValue(_FakeRandom()),
        screenAwakeProvider.overrideWithValue(awake),
      ],
      child: const App(),
    ));
    await tester.pumpAndSettle();

    await tester.tap(find.text('あそぶ'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).at(0), 'たろう');
    await tester.enterText(find.byType(TextField).at(1), 'はなこ');
    await tester.tap(find.text('はじめる'));
    await tester.pumpAndSettle();

    expect(find.text('たろう の番'), findsOneWidget);
    expect(awake.enabled, isTrue); // ゲーム中は画面を点けたまま
    await tester.tap(find.text('振る'));
    await tester.pump(const Duration(milliseconds: 1000));
    expect(find.text('ゾロ目'), findsOneWidget); // 4・4

    await tester.tap(find.text('次の人へ'));
    await tester.pumpAndSettle();
    expect(find.text('はなこ の番'), findsOneWidget);

    await tester.tap(find.text('振る'));
    await tester.pump(const Duration(milliseconds: 1000));
    expect(find.text('偶数'), findsOneWidget); // 3+5=8

    await tester.tap(find.text('おひらき'));
    await tester.pumpAndSettle();
    expect(awake.enabled, isFalse); // おひらきで解除
    expect(find.text('たろう'), findsOneWidget);
    expect(find.text('はなこ'), findsOneWidget);
  });
}
