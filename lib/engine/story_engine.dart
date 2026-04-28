import 'dart:async';

import 'package:my_stories_app/engine/story_persistence.dart';
import 'package:my_stories_app/models/action_model.dart';

import '../models/choice_option.dart';
import '../models/episode_model.dart';
import '../models/story_node_model.dart';
import 'action_executor.dart';
import 'game_state.dart';

class StoryEngine {
  final Episode episode;
  final GameState state;

  late Node _currentNode;

  final _stream = StreamController<Node>.broadcast();
  Stream<Node> get nodeStream => _stream.stream;

  Node get currentNode => _currentNode;

  StoryEngine({
    required this.episode,
    required this.state,
    String? startNodeOverride,
  }) {
    _currentNode =
    episode.nodes[startNodeOverride ?? episode.startNode]!;
    _emit();
  }

  void _emit() => _stream.add(_currentNode);

  void next() {
    if (_currentNode.nextNode != null) {
      _goTo(_currentNode.nextNode!);
    }
  }

  void choose(ChoiceOption option) {
    ActionExecutor.execute(state, option.actions.first);
    _goTo(option.goto);
  }

  void _goTo(String id) {
    final node = episode.nodes[id];
    if (node == null) return;

    /// ✅ always safe (list is never null)
    ActionExecutor.executeAll(state, node.actions);

    _currentNode = node;
    _emit();
  }

  List<ChoiceOption> availableChoices() =>
      _currentNode.choices?.options ?? [];

  Future<void> save() async {
    await StoryPersistence.save(
      nodeId: _currentNode.id,
      state: state.dump(),
    );
  }

  void dispose() => _stream.close();
}
