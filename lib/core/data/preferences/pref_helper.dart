import 'package:newst/imports.dart';

class PrefHelper {
  static late SharedPreferences prefs;

  //* Initialize _prefs
  static Future<void> init() async {
    prefs = await SharedPreferences.getInstance();
  }
}
