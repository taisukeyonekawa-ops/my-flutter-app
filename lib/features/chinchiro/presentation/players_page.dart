import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../application/chinchiro_controller.dart';
import '../domain/chinchiro_state.dart';

class PlayersPage extends ConsumerStatefulWidget {
  const PlayersPage({super.key});

  @override
  ConsumerState<PlayersPage> createState() => _PlayersPageState();
}

class _PlayersPageState extends ConsumerState<PlayersPage> {
  final _controllers = <TextEditingController>[];
  String? _error;

  @override
  void initState() {
    super.initState();
    final existing = ref.read(chinchiroControllerProvider).players;
    if (existing.isNotEmpty) {
      for (final p in existing) {
        _controllers.add(TextEditingController(text: p.name));
      }
    } else {
      for (var i = 0; i < ChinchiroState.minPlayers; i++) {
        _controllers.add(TextEditingController());
      }
    }
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  void _add() {
    if (_controllers.length >= ChinchiroState.maxPlayers) return;
    setState(() => _controllers.add(TextEditingController()));
  }

  void _remove(int index) {
    if (_controllers.length <= ChinchiroState.minPlayers) return;
    setState(() => _controllers.removeAt(index).dispose());
  }

  void _start() {
    final names = [
      for (var i = 0; i < _controllers.length; i++)
        _controllers[i].text.trim().isEmpty
            ? 'プレイヤー${i + 1}'
            : _controllers[i].text.trim(),
    ];
    final ok = ref.read(chinchiroControllerProvider.notifier).setPlayers(names);
    if (!ok) {
      setState(() => _error = '${ChinchiroState.minPlayers}〜'
          '${ChinchiroState.maxPlayers}人で登録してください');
      return;
    }
    context.go('/game');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('だれが飲む？'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                for (var i = 0; i < _controllers.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _controllers[i],
                            maxLength: 8,
                            style: const TextStyle(fontSize: 20),
                            decoration: InputDecoration(
                              labelText: 'プレイヤー${i + 1}',
                              counterText: '',
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: '削除',
                          onPressed: _controllers.length >
                                  ChinchiroState.minPlayers
                              ? () => _remove(i)
                              : null,
                          icon: const Icon(Icons.close),
                        ),
                      ],
                    ),
                  ),
                OutlinedButton.icon(
                  onPressed: _controllers.length < ChinchiroState.maxPlayers
                      ? _add
                      : null,
                  icon: const Icon(Icons.add),
                  label: Text('追加（最大${ChinchiroState.maxPlayers}人）'),
                ),
                if (_error != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Text(_error!,
                        style: TextStyle(
                            color: Theme.of(context).colorScheme.error)),
                  ),
                const SizedBox(height: 24),
                FilledButton(onPressed: _start, child: const Text('はじめる')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
