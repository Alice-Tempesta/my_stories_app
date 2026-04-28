import '../models/action_model.dart';
import 'game_state.dart';

class ActionExecutor {
  static void execute(GameState state, ActionModel action) {
    switch (action.type) {
      case 'set':
        if (action.target == null) return; // or throw
        state.set(action.target!, action.value);
        break;

      case 'increment':
        if (action.target == null) return;
        state.increment(action.target!, action.value ?? 1);
        break;

      case 'decrement':
        if (action.target == null) return;
        state.increment(action.target!, -(action.value ?? 1));
        break;

      default:
      // unknown action → ignore or log
        break;
    }
  }

  static void executeAll(GameState state, List<ActionModel> actions) {
    if (actions.isEmpty) return; // ✅ cheap fast-path

    for (final a in actions) {
      execute(state, a);
    }
  }
}
