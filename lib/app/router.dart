import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../features/chinchiro/presentation/game_page.dart';
import '../features/chinchiro/presentation/players_page.dart';
import '../features/chinchiro/presentation/result_page.dart';
import '../features/chinchiro/presentation/start_page.dart';

part 'router.g.dart';

@riverpod
GoRouter router(Ref ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const StartPage()),
      GoRoute(
        path: '/players',
        builder: (context, state) => const PlayersPage(),
      ),
      GoRoute(path: '/game', builder: (context, state) => const GamePage()),
      GoRoute(path: '/result', builder: (context, state) => const ResultPage()),
    ],
  );
}
