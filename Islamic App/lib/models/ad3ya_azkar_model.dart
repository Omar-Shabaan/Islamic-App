class Ad3yaAzkarModel {
  final int id;
  final String category;
  final String audio;
  final String filename;
  final List<Zekr> array;

  Ad3yaAzkarModel({
    required this.id,
    required this.category,
    required this.audio,
    required this.filename,
    required this.array,
  });

  factory Ad3yaAzkarModel.fromJson(Map<String, dynamic> json) {
    return Ad3yaAzkarModel(
      id: json['id'] != null ? int.tryParse(json['id'].toString()) ?? 0 : 0,
      category: json['category'] ?? '',
      audio: json['audio'] ?? '',
      filename: json['filename'] ?? '',
      array: (json['array'] as List)
          .map((item) => Zekr.fromJson(item))
          .toList(),
    );
  }
}

class Zekr {
  final int id;
  final String text;
  final int count;
  final String audio;
  final String filename;

  Zekr({
    required this.id,
    required this.text,
    required this.count,
    required this.audio,
    required this.filename,
  });

  factory Zekr.fromJson(Map<String, dynamic> json) {
    return Zekr(
      id: json['id'] != null ? int.tryParse(json['id'].toString()) ?? 0 : 0,
      text: json['text'] ?? '',
      count: json['count'] != null ? int.tryParse(json['count'].toString()) ?? 0 : 0,
      audio: json['audio'] ?? '',
      filename: json['filename'] ?? '',
    );
  }
}
