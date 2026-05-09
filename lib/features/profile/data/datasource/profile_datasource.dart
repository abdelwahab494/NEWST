import 'package:newst/imports.dart';

abstract class ProfileDatasource {
  Future<void> logoutUser();

  Future<void> saveUser(UserModel user);

  Future<UserModel?> getCurrentUser();
}

class ProfileHiveDatasource implements ProfileDatasource {
  final Box<UserModel> userBox;
  final Box<UserModel> sessionBox;

  ProfileHiveDatasource({required this.userBox, required this.sessionBox});

  @override
  Future<void> logoutUser() async {
    try {
      await sessionBox.delete(HiveHelper.currentUserKey);
    } catch (e, s) {
      debugPrint('logoutUser ERROR: $e');
      debugPrintStack(stackTrace: s);
      throw CacheException();
    }
  }

  @override
  Future<void> saveUser(UserModel user) async {
    try {
      await userBox.put(user.email, user);
      await sessionBox.put(HiveHelper.currentUserKey, user);
    } catch (e, s) {
      debugPrint('saveUser ERROR: $e');
      debugPrintStack(stackTrace: s);
      throw CacheException();
    }
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    try {
      return sessionBox.get(HiveHelper.currentUserKey);
    } catch (e, s) {
      debugPrint('getCurentUser ERROR: $e');
      debugPrintStack(stackTrace: s);
      throw CacheException();
    }
  }
}
