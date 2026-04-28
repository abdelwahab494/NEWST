class UserEntity {
  final int id;
  final String name;
  final String email;
  String? password;
  String? imagePath;
  String? countryName;
  String? countryCode;

  UserEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    this.imagePath,
    this.countryName,
    this.countryCode,
  });
}
