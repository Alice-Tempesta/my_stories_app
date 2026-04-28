class ActionModel {
  final String type;
  final String? target; // ✅ nullable
  final dynamic value;

  ActionModel({
    required this.type,
    this.target,
    this.value,
  });

  factory ActionModel.fromJson(Map<String, dynamic> json) {
    return ActionModel(
      type: json['type'] as String,
      target: json['target'] as String?, // ✅ safe cast
      value: json['value'],
    );
  }
}
