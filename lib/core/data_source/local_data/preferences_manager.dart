import 'package:shared_preferences/shared_preferences.dart';

class PreferencesManager {
  static final _instance = PreferencesManager._internal();

  PreferencesManager._internal();

  factory PreferencesManager() {
    return _instance;
  }

  SharedPreferences? _sharedPreferences;

  Future<void> init() async {
    _sharedPreferences ??= await SharedPreferences.getInstance();
  }

  SharedPreferences get _preferences {
    final preferences = _sharedPreferences;
    if (preferences == null) {
      throw StateError('PreferencesManager has not been initialized.');
    }
    return preferences;
  }

  // set

  Future<bool> setString(String key, String value) async {
    return _preferences.setString(key, value);
  }

  Future<bool> setInt(String key, int value) async {
    return _preferences.setInt(key, value);
  }

  Future<bool> setDouble(String key, double value) async {
    return _preferences.setDouble(key, value);
  }

  Future<bool> setBool(String key, bool value) async {
    return _preferences.setBool(key, value);
  }

  Future<bool> setStringList(String key, List<String> value) async {
    return _preferences.setStringList(key, value);
  }

  // get
  String? getString(String key) {
    return _preferences.getString(key);
  }

  int? getInt(String key) {
    return _preferences.getInt(key);
  }

  double? getDouble(String key) {
    return _preferences.getDouble(key);
  }

  bool? getBool(String key) {
    final value = _preferences.get(key);
    if (value is bool) return value;
    if (value is String) return bool.tryParse(value);
    return null;
  }

  List<String>? getStringList(String key) {
    return _preferences.getStringList(key);
  }

  //delete
  Future<bool> remove(String key) async {
    return _preferences.remove(key);
  }

  Future<bool> clear() async {
    return _preferences.clear();
  }
}
