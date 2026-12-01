import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

/// 画面を点けたままにする機能。テストで差し替えられるよう包んでいる。
class ScreenAwake {
  const ScreenAwake();

  Future<void> enable() => _safe(() => WakelockPlus.enable());
  Future<void> disable() => _safe(() => WakelockPlus.disable());

  // 非対応の環境でも、画面スリープ防止の失敗でゲームを止めない。
  Future<void> _safe(Future<void> Function() action) async {
    try {
      await action();
    } catch (_) {}
  }
}

final screenAwakeProvider = Provider<ScreenAwake>((ref) => const ScreenAwake());
