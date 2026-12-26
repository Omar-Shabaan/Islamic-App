class Hadith40NawawiModel {
  String description;
  String hadith;

  Hadith40NawawiModel({
    required this.description,
    required this.hadith,
    
  });

  factory Hadith40NawawiModel.fromJson(Map<String, dynamic> json) =>
      Hadith40NawawiModel(
        description: json["description"] ?? "",
        hadith: json["hadith"] ?? "",
      );
}
