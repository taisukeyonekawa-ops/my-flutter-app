import 'dice_result.dart';
import 'roll_kind.dart';

class Player {
  const Player({required this.name, this.history = const []});

  final String name;
  final List<DiceResult> history;

  int countOf(RollKind kind) => history.where((r) => r.kind == kind).length;

  Player addResult(DiceResult result) =>
      Player(name: name, history: [...history, result]);
}

class ChinchiroState {
  const ChinchiroState({
    this.players = const [],
    this.currentIndex = 0,
    this.lastResult,
  });

  static const minPlayers = 2;
  static const maxPlayers = 6;

  final List<Player> players;
  final int currentIndex;

  /// 直近の出目。まだ振っていなければ null。
  final DiceResult? lastResult;

  bool get canStart =>
      players.length >= minPlayers && players.length <= maxPlayers;

  Player? get currentPlayer =>
      players.isEmpty ? null : players[currentIndex];

  ChinchiroState copyWith({
    List<Player>? players,
    int? currentIndex,
    DiceResult? lastResult,
    bool clearLastResult = false,
  }) =>
      ChinchiroState(
        players: players ?? this.players,
        currentIndex: currentIndex ?? this.currentIndex,
        lastResult: clearLastResult ? null : (lastResult ?? this.lastResult),
      );
}
