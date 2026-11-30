import 'package:flutter_test/flutter_test.dart';
import 'package:my_flutter_app/features/chinchiro/domain/dice_result.dart';
import 'package:my_flutter_app/features/chinchiro/domain/roll_kind.dart';

void main() {
  test('全36通りの判定がルールどおり', () {
    for (var a = 1; a <= 6; a++) {
      for (var b = 1; b <= 6; b++) {
        final kind = DiceResult(a, b).kind;
        if (a == b) {
          expect(kind, RollKind.zorome, reason: '$a,$b');
        } else if ((a + b).isEven) {
          expect(kind, RollKind.even, reason: '$a,$b');
        } else {
          expect(kind, RollKind.odd, reason: '$a,$b');
        }
      }
    }
  });

  test('ゾロ目は偶数より優先される（4・4）', () {
    expect(DiceResult(4, 4).kind, RollKind.zorome);
  });

  test('3+5=8 は偶数、2+5=7 は奇数', () {
    expect(DiceResult(3, 5).kind, RollKind.even);
    expect(DiceResult(2, 5).kind, RollKind.odd);
  });
}
