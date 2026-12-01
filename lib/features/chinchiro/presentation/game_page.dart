import 'dart:async';
import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/theme.dart';
import '../application/chinchiro_controller.dart';
import '../application/screen_awake.dart';
import '../domain/roll_kind.dart';
import 'dice_face.dart';

class GamePage extends ConsumerStatefulWidget {
  const GamePage({super.key});

  @override
  ConsumerState<GamePage> createState() => _GamePageState();
}

class _GamePageState extends ConsumerState<GamePage> {
  static const _ticks = 10;
  static const _tickInterval = Duration(milliseconds: 70);

  final _visual = Random(); // 回転中の見た目だけに使う（結果には無関係）
  Timer? _timer;
  bool _rolling = false;
  int _a = 3;
  int _b = 4;
  late final ScreenAwake _awake;

  @override
  void initState() {
    super.initState();
    // ゲーム中は画面が暗くならないようにする。
    _awake = ref.read(screenAwakeProvider);
    _awake.enable();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _awake.disable();
    super.dispose();
  }

  void _roll() {
    if (_rolling) return;
    setState(() => _rolling = true);
    var n = 0;
    _timer = Timer.periodic(_tickInterval, (t) {
      n++;
      if (n < _ticks) {
        setState(() {
          _a = _visual.nextInt(6) + 1;
          _b = _visual.nextInt(6) + 1;
        });
        return;
      }
      t.cancel();
      final result = ref.read(chinchiroControllerProvider.notifier).roll();
      setState(() {
        if (result != null) {
          _a = result.first;
          _b = result.second;
        }
        _rolling = false;
      });
    });
  }

  Color _kindColor(RollKind kind) => switch (kind) {
        RollKind.zorome => AppColors.gold,
        RollKind.even => AppColors.cream,
        RollKind.odd => AppColors.cream,
      };

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(chinchiroControllerProvider);
    final player = state.currentPlayer;
    if (player == null) {
      // 直接アクセスされた場合は登録画面へ戻す。
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) context.go('/players');
      });
      return const Scaffold();
    }
    final result = state.lastResult;
    final shownResult = _rolling ? null : result;

    return Scaffold(
      appBar: AppBar(
        title: const Text('チンチロ'),
        automaticallyImplyLeading: false,
        actions: [
          TextButton(
            onPressed: _rolling ? null : () => context.go('/result'),
            child: const Text('おひらき',
                style: TextStyle(color: AppColors.gold, fontSize: 16)),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Text('${player.name} の番',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          color: AppColors.gold,
                          fontSize: 30,
                          fontWeight: FontWeight.bold)),
                  const Spacer(),
                  Opacity(
                    opacity: result == null && !_rolling ? 0.45 : 1,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        DiceFace(value: _a),
                        const SizedBox(width: 24),
                        DiceFace(value: _b),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  SizedBox(
                    height: 70,
                    child: Text(
                      shownResult == null
                          ? (_rolling ? '……' : 'サイコロを振ろう')
                          : shownResult.kind.label,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: shownResult == null ? 22 : 56,
                        fontWeight: FontWeight.w900,
                        color: shownResult == null
                            ? AppColors.cream.withValues(alpha: 0.7)
                            : _kindColor(shownResult.kind),
                      ),
                    ),
                  ),
                  const Spacer(),
                  if (result == null || _rolling)
                    FilledButton(
                      onPressed: _rolling ? null : _roll,
                      child: const Text('振る'),
                    )
                  else
                    FilledButton(
                      onPressed: () => ref
                          .read(chinchiroControllerProvider.notifier)
                          .nextPlayer(),
                      child: const Text('次の人へ'),
                    ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    alignment: WrapAlignment.center,
                    children: [
                      for (final p in state.players)
                        Chip(
                          label: Text(p.name),
                          backgroundColor: identical(p, player)
                              ? AppColors.lantern
                              : AppColors.surface,
                          side: BorderSide(
                              color: AppColors.gold.withValues(alpha: 0.4)),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
