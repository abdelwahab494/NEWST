import 'package:newst/imports.dart';

class OnboardingHelper {
  static const String onboardingBoolKey = "onboardingBoolKey";
  static final SharedPreferences _prefs = PrefHelper.prefs;

  static bool getOnboardingBool() {
    return _prefs.getBool(onboardingBoolKey) ?? false;
  }

  static Future<void> setOnboardingBool(bool value) async {
    await _prefs.setBool(onboardingBoolKey, value);
  }

  static Future<void> removeOnboardingBool() async {
    await _prefs.remove(onboardingBoolKey);
  }
}
