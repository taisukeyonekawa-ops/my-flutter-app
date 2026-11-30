/// 出目の判定種別。
enum RollKind {
  zorome('ゾロ目'),
  even('偶数'),
  odd('奇数');

  const RollKind(this.label);
  final String label;
}
