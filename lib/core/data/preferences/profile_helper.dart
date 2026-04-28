import 'package:newst/imports.dart';

class ProfileHelper {
  static const String countryKey = "countryKey";
  static final SharedPreferences _prefs = PrefHelper.prefs;

  static Future<void> saveCountry(Country country) async {
    final String countryString = jsonEncode(country.toJson());
    await _prefs.setString(countryKey, countryString);
  }

  static Future<void> removeCountry() async {
    await _prefs.remove(countryKey);
  }

  static Country? getCountry() {
    final String? countryString = _prefs.getString(countryKey);
    return countryString == null
        ? null
        : Country.from(json: jsonDecode(countryString));
  }
}
