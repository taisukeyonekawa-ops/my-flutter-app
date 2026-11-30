import 'roll_kind.dart';

/// サイコロ2個の結果。判定は目から計算する。
class DiceResult {
  DiceResult(this.first, this.second)
      : assert(first >= 1 && first <= 6),
        assert(second >= 1 && second <= 6);

  final int first;
  final int second;

  int get sum => first + second;

  /// ゾロ目を最優先し、それ以外は合計の偶奇で判定する。
  RollKind get kind {
    if (first == second) return RollKind.zorome;
    return sum.isEven ? RollKind.even : RollKind.odd;
  }

  @override
  bool operator ==(Object other) =>
      other is DiceResult && other.first == first && other.second == second;

  @override
  int get hashCode => Object.hash(first, second);
}
