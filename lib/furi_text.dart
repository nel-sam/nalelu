class FuriText {
  final String text;
  final String furigana;
  final bool emphasize;
  final bool boldText;

  FuriText(
      {required this.text,
      this.furigana = '',
      this.emphasize = false,
      this.boldText = false});
  Map<String, dynamic> toJson() {
    return {
      'text': text,
      'furigana': furigana,
      'emphasize': emphasize,
      'boldText': boldText
    };
  }

  factory FuriText.fromJson(Map<String, dynamic> json) {
    return FuriText(
      text: json['text'],
      furigana: json['furigana'],
      emphasize: json['emphasize'],
      boldText: json['boldText'] ?? false,
    );
  }
}
