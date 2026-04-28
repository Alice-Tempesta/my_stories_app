class DialogLine {
  final String? speaker;
  final String text;

  DialogLine({this.speaker, required this.text});

  factory DialogLine.fromJson(Map<String, dynamic> json) {
    return DialogLine(
      speaker: json['speaker'],
      text: json['text'],
    );
  }
}
