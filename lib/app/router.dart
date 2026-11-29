import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../features/counter/presentation/counter_detail_page.dart';
import '../features/counter/presentation/counter_page.dart';

part 'router.g.dart';

@riverpod
GoRouter router(Ref ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const CounterPage(),
        routes: [
          GoRoute(
            path: 'detail',
            builder: (context, state) => const CounterDetailPage(),
          ),
        ],
      ),
    ],
  );
}
