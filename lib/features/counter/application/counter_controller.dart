import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../domain/counter_state.dart';

part 'counter_controller.g.dart';

@riverpod
class CounterController extends _$CounterController {
  @override
  CounterState build() => const CounterState();

  void increment() => state = state.copyWith(count: state.count + 1);
}
