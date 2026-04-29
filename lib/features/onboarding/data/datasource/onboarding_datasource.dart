import 'package:newst/imports.dart';

abstract class OnboardingDatasource {
  Future<bool?> getOnboardingBool();

  Future<void> setOnboardingBool(bool value);

  Future<void> deleteOnboadringBool();

  Future<bool> isLoggedIn();
}

class OnboardingHiveDatasource implements OnboardingDatasource {
  final Box<dynamic> settingsBox;
  final Box<UserModel> sessionBox;

  OnboardingHiveDatasource({
    required this.settingsBox,
    required this.sessionBox,
  });

  @override
  Future<void> deleteOnboadringBool() async {
    try {
      await settingsBox.delete(HiveHelper.onboardingKey);
    } catch (e, s) {
      debugPrint(e.toString());
      debugPrintStack(stackTrace: s);
      throw CacheException();
    }
  }

  @override
  Future<bool?> getOnboardingBool() async {
    try {
      return settingsBox.get(HiveHelper.onboardingKey);
    } catch (e, s) {
      debugPrint(e.toString());
      debugPrintStack(stackTrace: s);
      throw CacheException();
    }
  }

  @override
  Future<void> setOnboardingBool(bool value) async {
    try {
      await settingsBox.put(HiveHelper.onboardingKey, value);
    } catch (e, s) {
      debugPrint(e.toString());
      debugPrintStack(stackTrace: s);
      throw CacheException();
    }
  }

  @override
  Future<bool> isLoggedIn() async {
    try {
      final user = sessionBox.get(HiveHelper.currentUserKey);
      return user != null ? true : false;
    } catch (e, s) {
      debugPrint(e.toString());
      debugPrintStack(stackTrace: s);
      throw CacheException();
    }
  }
}
