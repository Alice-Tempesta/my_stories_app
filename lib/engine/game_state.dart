class GameState {
  final Map<String, dynamic> _globals = {};

  GameState([Map<String, dynamic>? initial]) {
    if (initial != null) _globals.addAll(initial);
  }

  dynamic get(String key) => _globals[key];

  void set(String key, dynamic value) => _globals[key] = value;

  void increment(String key, num value) {
    final current = (_globals[key] ?? 0) as num;
    _globals[key] = current + value;
  }

  Map<String, dynamic> dump() => _globals;
}
