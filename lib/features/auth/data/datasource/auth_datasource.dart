import 'package:newst/imports.dart';

abstract class AuthDatasource {
  Future<void> saveUser(UserModel user);

  Future<void> deleteUser(String email);

  Future<List<UserModel>> getAllUsers();

  Future<void> loginUser(UserModel user);

  Future<void> logoutUser();

  Future<UserModel?> getCurrentUser();

  Future<UserModel?> getUserByEmail(String email);
}

class AuthHiveDatasource implements AuthDatasource {
  static const String currentUserKey = "current_user";
  final Box<UserModel> userBox;
  final Box<UserModel> sessionBox;

  AuthHiveDatasource({required this.userBox, required this.sessionBox});

  @override
  Future<void> deleteUser(String email) async {
    try {
      await userBox.delete(email);
    } catch (e, s) {
      debugPrint('saveUser ERROR: $e');
      debugPrintStack(stackTrace: s);
      throw CacheException();
    }
  }

  @override
  Future<List<UserModel>> getAllUsers() async {
    try {
      return userBox.values.toList();
    } catch (e, s) {
      debugPrint('saveUser ERROR: $e');
      debugPrintStack(stackTrace: s);
      throw CacheException();
    }
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    try {
      return sessionBox.get(currentUserKey);
    } catch (e, s) {
      debugPrint('saveUser ERROR: $e');
      debugPrintStack(stackTrace: s);
      throw CacheException();
    }
  }

  @override
  Future<void> loginUser(UserModel user) async {
    try {
      await sessionBox.put(currentUserKey, user);
    } catch (e, s) {
      debugPrint('saveUser ERROR: $e');
      debugPrintStack(stackTrace: s);
      throw CacheException();
    }
  }

  @override
  Future<void> logoutUser() async {
    try {
      await sessionBox.delete(currentUserKey);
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
