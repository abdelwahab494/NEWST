import 'package:newst/imports.dart';

part 'user_model.g.dart';

@HiveType(typeId: 0)
class UserModel {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String email;

  @HiveField(3)
  String? password;

  @HiveField(4)
  String? imagePath;

  @HiveField(5)
  String? countryName;

  @HiveField(6)
  String? countryCode;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.password,
    this.imagePath,
    this.countryName,
    this.countryCode,
  });

  factory UserModel.fromEntity(UserEntity user) {
    return UserModel(
      id: user.id,
      name: user.name,
      email: user.email,
      password: user.password,
      imagePath: user.imagePath,
      countryName: user.countryName,
      countryCode: user.countryCode,
    );
  }

  UserEntity toEntity() {
    return UserEntity(
      id: id,
      name: name,
      email: email,
      password: password,
      imagePath: imagePath,
      countryName: countryName,
      countryCode: countryCode,
    );
  }

  UserModel copyWith({
    int? id,
    String? name,
    String? email,
    String? password,
    String? imagePath,
    String? countryName,
    String? countryCode,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      imagePath: imagePath ?? this.imagePath,
      countryName: countryName ?? this.countryName,
      countryCode: countryCode ?? this.countryCode,
    );
  }
}
