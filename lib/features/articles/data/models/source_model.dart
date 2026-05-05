import 'package:newst/imports.dart';

part 'source_model.g.dart';

@HiveType(typeId: 1)
class SourceModel {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String name;

  SourceModel({required this.id, required this.name});

  factory SourceModel.fromMap(Map<String, dynamic> map) =>
      SourceModel(id: map["id"] ?? "Unknown", name: map["name"] ?? "Unknown");

  Map<String, dynamic> toMap() => {"id": id, "name": name};

  factory SourceModel.fromEntity(SourceEntity entity) {
    return SourceModel(id: entity.id, name: entity.name);
  }

  SourceEntity toEntity() {
    return SourceEntity(id: id, name: name);
  }
}
