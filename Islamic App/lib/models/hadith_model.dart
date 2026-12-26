import 'dart:convert';

List<HadithModel> hadithModelFromJson(String str) => List<HadithModel>.from(json.decode(str).map((x) => HadithModel.fromJson(x)));

String hadithModelToJson(List<HadithModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class HadithModel {
    int id;
    String narrator;
    String text;
    String source;

    HadithModel({
        required this.id,
        required this.narrator,
        required this.text,
        required this.source,
    });

    factory HadithModel.fromJson(Map<String, dynamic> json) => HadithModel(
        id: json["id"] ?? 0,
        narrator: json["narrator"] ?? "",
        text: json["text"] ?? "",
        source: json["source"]  ?? "",
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "narrator": narrator,
        "text": text,
        "source": source,
    };
}
