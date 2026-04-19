class ZekrModel {
  String text;
  String count;
  int targetCount;
  int currentCount;
  String? translation;

  ZekrModel({
    required this.text,
    required this.count,
    required this.targetCount,
    this.currentCount = 0,
    this.translation,
  });

  Map<String, dynamic> toJson() {
    return {
      'text': text,
      'count': count,
      'targetCount': targetCount,
      'currentCount': currentCount,
      'translation': translation,
    };
  }

  factory ZekrModel.fromJson(Map<String, dynamic> json) {
    return ZekrModel(
      text: json['text'],
      count: json['count'],
      targetCount: json['targetCount'],
      currentCount: json['currentCount'] ?? 0,
      translation: json['translation'],
    );
  }
}