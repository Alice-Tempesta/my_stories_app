import '../engine/choice_block.dart';
import 'action_model.dart';
import 'character_model.dart';
import 'dialog.dart';

class Node {
  final String id;
  final String? background;

  final List<DialogLine> dialog;
  final List<CharacterModel> characters;
  final ChoiceBlock? choices;
  final List<ActionModel> actions;

  final String? nextNode;
  final bool isEnd;

  Node({
    required this.id,
    required this.dialog,
    required this.characters,
    required this.actions,
    this.background,
    this.choices,
    this.nextNode,
    required this.isEnd,
  });

  factory Node.fromJson(Map<String, dynamic> json) {
    return Node(
      id: json['id'],

      background: json['background'],

      dialog: (json['dialog'] as List? ?? const [])
          .map((e) => DialogLine.fromJson(e))
          .toList(),

      /// ✅ ALWAYS non-null
      characters: (json['characters'] as List? ?? const [])
          .map((e) => CharacterModel.fromJson(e))
          .toList(),

      /// ✅ ALWAYS non-null
      actions: (json['actions'] as List? ?? const [])
          .map((e) => ActionModel.fromJson(e))
          .toList(),

      choices: json['choices'] != null
          ? ChoiceBlock.fromJson(json['choices'])
          : null,

      nextNode: json['next_node'],
      isEnd: json['is_end'] ?? false,
    );
  }
}
