import 'package:newst/imports.dart';

class LoginHelper {
  static const String isLoginKey = "isLoginKey";
  static final SharedPreferences _prefs = PrefHelper.prefs;

  static bool getLoginBool() {
    return _prefs.getBool(isLoginKey) ?? false;
  }

  static Future<void> setLoginBool(bool value) async {
    await _prefs.setBool(isLoginKey, value);
  }

  static Future<void> removeLoginBool() async {
    await _prefs.remove(isLoginKey);
  }
}