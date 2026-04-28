import 'package:newst/imports.dart';

class AuthHelper {
  static const String isLoginKey = "isLoginKey";
  static const String userNameKey = "userNameKey";
  static const String userEmailKey = "userEmailKey";
  static const String userPasswordKey = "userPasswordKey";
  static final SharedPreferences _prefs = PrefHelper.prefs;

  //* Login bool
  static bool getLoginBool() {
    return _prefs.getBool(isLoginKey) ?? false;
  }

  static Future<void> setLoginBool(bool value) async {
    await _prefs.setBool(isLoginKey, value);
  }

  static Future<void> removeLoginBool() async {
    await _prefs.remove(isLoginKey);
  }

  //* User Email
  static String? getUserName() {
    return _prefs.getString(userNameKey);
  }

  static Future<void> setUserName(String name) async {
    await _prefs.setString(userNameKey, name);
  }

  static Future<void> removeUserName() async {
    await _prefs.remove(userNameKey);
  }

  //* User Email
  static String? getUserEmail() {
    return _prefs.getString(userEmailKey);
  }

  static Future<void> setUserEmail(String email) async {
    await _prefs.setString(userEmailKey, email);
  }

  static Future<void> removeUserEmail() async {
    await _prefs.remove(userEmailKey);
  }

  //* User Password
  static String? getUserPassword() {
    return _prefs.getString(userPasswordKey);
  }

  static Future<void> setUserPassword(String password) async {
    await _prefs.setString(userPasswordKey, password);
  }

  static Future<void> removeUserPassword() async {
    await _prefs.remove(userPasswordKey);
  }
}
