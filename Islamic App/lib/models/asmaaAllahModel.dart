import 'dart:convert';

List<AsmaaAllahModel> asmaaAllahModelFromJson(String str) => List<AsmaaAllahModel>.from(json.decode(str).map((x) => AsmaaAllahModel.fromJson(x)));

String asmaaAllahModelToJson(List<AsmaaAllahModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class AsmaaAllahModel {
    int id;
    String name;
    String text;

    AsmaaAllahModel({
        required this.id,
        required this.name,
        required this.text,
    });

    factory AsmaaAllahModel.fromJson(Map<String, dynamic> json) => AsmaaAllahModel(
        id: json["id"],
        name: json["name"],
        text: json["text"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "text": text,
    };
}