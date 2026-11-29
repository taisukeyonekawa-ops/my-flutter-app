import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../application/counter_controller.dart';

class CounterDetailPage extends ConsumerWidget {
  const CounterDetailPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(counterControllerProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Detail')),
      body: Center(child: Text('count = ${state.count}')),
    );
  }
}
