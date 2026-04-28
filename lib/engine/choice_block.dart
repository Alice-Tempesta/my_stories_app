import '../models/choice_option.dart';

class ChoiceBlock {
  final String prompt;
  final List<ChoiceOption> options;

  ChoiceBlock({
    required this.prompt,
    required this.options,
  });

  factory ChoiceBlock.fromJson(Map<String, dynamic> json) {
    return ChoiceBlock(
      prompt: json['prompt'],
      options: (json['options'] as List)
          .map((e) => ChoiceOption.fromJson(e))
          .toList(),
    );
  }
}
