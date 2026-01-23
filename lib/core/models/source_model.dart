class SourceModel {
  final String id;
  final String name;

  SourceModel({required this.id, required this.name});

  factory SourceModel.fromJson(Map<String, dynamic> json) =>
      SourceModel(id: json["id"] ?? "Unknown", name: json["name"] ?? "Unknown");

  Map<String, dynamic> toJson() => {"id": id, "name": name};
}
