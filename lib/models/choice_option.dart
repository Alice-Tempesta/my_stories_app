import 'action_model.dart';

class ChoiceOption {
  final String text;
  final String goto;
  final List<ActionModel> actions;

  ChoiceOption({
    required this.text,
    required this.goto,
    required this.actions,
  });

  factory ChoiceOption.fromJson(Map<String, dynamic> json) {
    return ChoiceOption(
      text: json['text'],
      goto: json['goto'],

      /// ✅ FIXED
      actions: (json['actions'] as List? ?? const [])
          .map((e) => ActionModel.fromJson(e))
          .toList(),
    );
  }
}
