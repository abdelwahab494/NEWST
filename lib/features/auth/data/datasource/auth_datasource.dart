import 'package:newst/imports.dart';

abstract class AuthDatasource {
  Future<void> saveUser(UserModel user);

  Future<void> loginUser(UserModel user);

  Future<UserModel?> getCurrentUser();

  Future<UserModel?> getUserByEmail(String email);
}

class AuthHiveDatasource implements AuthDatasource {
  final Box<UserModel> userBox;
  final Box<UserModel> sessionBox;

  AuthHiveDatasource({required this.userBox, required this.sessionBox});

  @override
  Future<UserModel?> getCurrentUser() async {
    try {
      return sessionBox.get(HiveHelper.currentUserKey);
    } catch (e, s) {
      debugPrint('saveUser ERROR: $e');
      debugPrintStack(stackTrace: s);
      throw CacheException();
    }
  }

  @override
  Future<void> loginUser(UserModel user) async {
    try {
      await sessionBox.put(HiveHelper.currentUserKey, user);
    } catch (e, s) {
      debugPrint('saveUser ERROR: $e');
      debugPrintStack(stackTrace: s);
      throw CacheException();
    }
  }

  @override
  Future<void> saveUser(UserModel user) async {
    try {
      await userBox.put(user.email, user);
    } catch (e, s) {
      debugPrint('saveUser ERROR: $e');
      debugPrintStack(stackTrace: s);
      throw CacheException();
    }
  }

  @override
  Future<UserModel?> getUserByEmail(String email) async {
    try {
      return userBox.values.firstWhereOrNull((u) => u.email == email);
    } catch (e, s) {
      debugPrint('saveUser ERROR: $e');
      debugPrintStack(stackTrace: s);
      throw CacheException();
    }
  }
}
