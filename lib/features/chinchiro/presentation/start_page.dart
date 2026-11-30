import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/theme.dart';
import '../application/chinchiro_controller.dart';
import 'lantern.dart';

class StartPage extends ConsumerWidget {
  const StartPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Lantern(text: 'チンチロ'),
                  const SizedBox(height: 28),
                  const Text(
                    'サイコロ2個で、ゾロ目・偶数・奇数！',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.gold, fontSize: 18),
                  ),
                  const SizedBox(height: 32),
                  FilledButton(
                    onPressed: () {
                      ref.read(chinchiroControllerProvider.notifier).reset();
                      context.go('/players');
                    },
                    child: const Text('あそぶ'),
                  ),
                  const SizedBox(height: 14),
                  OutlinedButton(
                    onPressed: () => _showRules(context),
                    child: const Text('ルール'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showRules(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text('ルール', style: TextStyle(color: AppColors.gold)),
        content: const Text(
          '・サイコロを2個振ります。\n'
          '・2個の目が同じなら「ゾロ目」。\n'
          '・ゾロ目以外は、合計が偶数なら「偶数」、奇数なら「奇数」。\n'
          '・ゾロ目が最優先です（4・4は「ゾロ目」）。\n'
          '・点数や賭けはなし。出た結果を記録するだけです。\n'
          '・好きなタイミングで終了できます。',
          style: TextStyle(fontSize: 16, height: 1.6),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('とじる'),
          ),
        ],
      ),
    );
  }
}
