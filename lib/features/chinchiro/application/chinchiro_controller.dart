import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/chinchiro_state.dart';
import '../domain/dice_result.dart';

/// 乱数生成器。テストで差し替えられるようにする。
final randomProvider = Provider<Random>((ref) => Random());

final chinchiroControllerProvider =
    NotifierProvider<ChinchiroController, ChinchiroState>(
        ChinchiroController.new);

class ChinchiroController extends Notifier<ChinchiroState> {
  @override
  ChinchiroState build() => const ChinchiroState();

  /// プレイヤーを登録する（ゲーム開始前）。人数が不正なら false。
  bool setPlayers(List<String> names) {
    final trimmed =
        names.map((n) => n.trim()).where((n) => n.isNotEmpty).toList();
    if (trimmed.length < ChinchiroState.minPlayers ||
        trimmed.length > ChinchiroState.maxPlayers) {
      return false;
    }
    state = ChinchiroState(
      players: [for (final n in trimmed) Player(name: n)],
    );
    return true;
  }

  /// 現在のプレイヤーがサイコロを振り、結果を記録する。
  DiceResult? roll() {
    final player = state.currentPlayer;
    if (player == null) return null;
    final random = ref.read(randomProvider);
    final result = DiceResult(random.nextInt(6) + 1, random.nextInt(6) + 1);
    final players = [...state.players];
    players[state.currentIndex] = player.addResult(result);
    state = state.copyWith(players: players, lastResult: result);
    return result;
  }

  /// 次のプレイヤーに交代する。
  void nextPlayer() {
    if (state.players.isEmpty) return;
    state = state.copyWith(
      currentIndex: (state.currentIndex + 1) % state.players.length,
      clearLastResult: true,
    );
  }

  /// 同じメンバーで記録だけ消して再開する。
  void restart() {
    state = ChinchiroState(
      players: [for (final p in state.players) Player(name: p.name)],
    );
  }

  /// メンバーも含めて初期状態に戻す。
  void reset() => state = const ChinchiroState();
}
