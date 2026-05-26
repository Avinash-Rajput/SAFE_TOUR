import 'package:hive_flutter/hive_flutter.dart';

class HiveService {
  static const String _userPrefsBox = 'user_prefs';

  // Keys
  static const String _keyOnboardingComplete = 'onboarding_complete';
  static const String _keyCachedCity = 'cached_city';
  static const String _keyUserUid = 'user_uid';

  static Box get _box => Hive.box(_userPrefsBox);

  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(_userPrefsBox);
  }

  // ── Onboarding ───────────────────────────────────────────
  static Future<void> setOnboardingComplete() async {
    await _box.put(_keyOnboardingComplete, true);
  }

  static bool isOnboardingComplete() {
    return _box.get(_keyOnboardingComplete, defaultValue: false) as bool;
  }

  // ── City ─────────────────────────────────────────────────
  static Future<void> setCachedCity(String city) async {
    await _box.put(_keyCachedCity, city);
  }

  static String getCachedCity() {
    return _box.get(_keyCachedCity, defaultValue: 'bangalore') as String;
  }

  // ── User ─────────────────────────────────────────────────
  static Future<void> setUserUid(String uid) async {
    await _box.put(_keyUserUid, uid);
  }

  static String? getUserUid() {
    return _box.get(_keyUserUid) as String?;
  }

  static Future<void> clearAll() async {
    await _box.clear();
  }
}
