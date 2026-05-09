import 'package:newst/imports.dart';

// ignore: must_be_immutable
class UserEntity extends Equatable {
  final int id;
  final String name;
  final String email;
  String? password;
  String? imagePath;
  String? countryName;
  String? countryCode;

  static const _sentinel = Object();

  UserEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    this.imagePath,
    this.countryName,
    this.countryCode,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    email,
    password,
    imagePath,
    countryName,
    countryCode,
  ];

  UserEntity copyWith({
    int? id,
    String? name,
    String? email,
    String? password,
    Object? imagePath = _sentinel,
    String? countryName,
    String? countryCode,
  }) {
    return UserEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      imagePath: imagePath == _sentinel ? this.imagePath : imagePath as String?,
      countryName: countryName ?? this.countryName,
      countryCode: countryCode ?? this.countryCode,
    );
  }
}
