class CharacterModel {
  final String? name;
  final String? emotion; // ← renamed from "expression"
  final String? position;

  CharacterModel({
    required this.name,
    required this.emotion,
    required this.position,
  });

  factory CharacterModel.fromJson(Map<String, dynamic> json) {
    return CharacterModel(
      name: json['char'],
      emotion: json['emotion'], // safe default
      position: json['position'],
    );
  }
}
