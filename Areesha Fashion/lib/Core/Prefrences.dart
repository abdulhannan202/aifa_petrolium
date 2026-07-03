import 'package:shared_preferences/shared_preferences.dart';

class AppPreferences {
  static SharedPreferences? _pref;

  static const String username = "username";
  static const String password = "password";
  static const String isLoggedIn = "isLoggedIn";
  static const int userid=0;
  static Future<void> initializeSharedPrefs() async {
    _pref = await SharedPreferences.getInstance();
  }

  static Future<void> setString(String key, String value) async {
    await _pref?.setString(key, value);
  }

  static String getString(String key) {
    return _pref?.getString(key) ?? '';
  }

  static Future<void> setBoolean(String key, bool value) async {
    await _pref?.setBool(key, value);
  }

  static bool getBool(String key) {
    return _pref?.getBool(key) ?? false;
  }

  static Future<bool> clearPreferences() async {
    return await _pref?.clear() ?? false;
  }

  static Future<bool> removeKey(String key) async {
    return await _pref?.remove(key) ?? false;
  }
  static Future<bool> setInt(String key, int value) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.setInt(key, value);
  }

  static int? getInt(String key) {
    return _pref?.getInt(key);
  }
}