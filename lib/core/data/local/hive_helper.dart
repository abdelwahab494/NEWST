import 'package:newst/imports.dart';

class HiveHelper {
  static const String userBoxName = "userBox";
  static const String sessionBoxName = "sessionBox";

  static Box<UserModel> get userBox => Hive.box<UserModel>(userBoxName);
  static Box<UserModel> get sessionBox => Hive.box<UserModel>(sessionBoxName);

  static Future<void> init() async {
    await Hive.initFlutter();
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(UserModelAdapter());
    }
    await Hive.openBox<UserModel>(userBoxName);
    await Hive.openBox<UserModel>(sessionBoxName);
  }
}
