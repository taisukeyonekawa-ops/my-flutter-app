import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/theme.dart';
import '../application/chinchiro_controller.dart';
import '../domain/roll_kind.dart';

class ResultPage extends ConsumerWidget {
  const ResultPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(chinchiroControllerProvider);
    final controller = ref.read(chinchiroControllerProvider.notifier);
    const headStyle = TextStyle(
        color: AppColors.gold, fontSize: 16, fontWeight: FontWeight.bold);
    const cellStyle = TextStyle(fontSize: 20);

    return Scaffold(
      appBar: AppBar(
        title: const Text('おひらき'),
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                        color: AppColors.gold.withValues(alpha: 0.5)),
                  ),
                  child: Table(
                    defaultVerticalAlignment:
                        TableCellVerticalAlignment.middle,
                    columnWidths: const {0: FlexColumnWidth(2.2)},
                    children: [
                      TableRow(children: [
                        const Text('名前', style: headStyle),
                        for (final k in RollKind.values)
                          Text(k.label,
                              textAlign: TextAlign.center, style: headStyle),
                        const Text('計',
                            textAlign: TextAlign.center, style: headStyle),
                      ]),
                      for (final p in state.players)
                        TableRow(children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: Text(p.name,
                                overflow: TextOverflow.ellipsis,
                                style: cellStyle),
                          ),
                          for (final k in RollKind.values)
                            Text('${p.countOf(k)}',
                                textAlign: TextAlign.center,
                                style: cellStyle.copyWith(
                                    color: k == RollKind.zorome
                                        ? AppColors.gold
                                        : AppColors.cream)),
                          Text('${p.history.length}',
                              textAlign: TextAlign.center, style: cellStyle),
                        ]),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                FilledButton(
                  onPressed: () {
                    controller.restart();
                    context.go('/game');
                  },
                  child: const Text('同じメンバーでもう一度'),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () => context.go('/players'),
                  child: const Text('メンバーを変える'),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () {
                    controller.reset();
                    context.go('/');
                  },
                  child: const Text('タイトルへ'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
