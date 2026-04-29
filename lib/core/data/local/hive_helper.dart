import 'package:newst/imports.dart';

class HiveHelper {
  static const String userBoxName = "userBox";
  static const String sessionBoxName = "sessionBox";
  static const String settingsBoxName = "settingsBox";

  static Box<UserModel> get userBox => Hive.box<UserModel>(userBoxName);
  static Box<UserModel> get sessionBox => Hive.box<UserModel>(sessionBoxName);
  static Box<dynamic> get settingsBox => Hive.box<dynamic>(settingsBoxName);

  static Future<void> init() async {
    await Hive.initFlutter();
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(UserModelAdapter());
    }
    await Hive.openBox<UserModel>(userBoxName);
    await Hive.openBox<UserModel>(sessionBoxName);
    await Hive.openBox<dynamic>(settingsBoxName);
  }

  static const String currentUserKey = "current_user";
  static const onboardingKey = "onboardingKey";
}
