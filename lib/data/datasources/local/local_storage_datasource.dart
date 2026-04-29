import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/errors/exceptions.dart';

/// Abstract interface for local storage.
abstract interface class LocalStorageDataSource {
  Future<void> saveToken(String token);
  Future<String?> getToken();
  Future<void> clearToken();
  Future<void> saveUserJson(String json);
  Future<String?> getUserJson();
  Future<void> clearUserJson();
  Future<void> saveLanguageCode(String code);
  Future<String?> getLanguageCode();
  Future<void> saveThemeMode(String mode);
  Future<String?> getThemeMode();
  Future<void> setOnboardingDone(bool value);
  Future<bool> isOnboardingDone();
  Future<void> clearAll();
}

/// SharedPreferences implementation.
class LocalStorageDataSourceImpl implements LocalStorageDataSource {
  final SharedPreferences _prefs;
  const LocalStorageDataSourceImpl(this._prefs);

  T _guard<T>(T Function() fn) {
    try {
      return fn();
    } catch (e) {
      throw const CacheException();
    }
  }

  @override
  Future<void> saveToken(String token) async =>
      _guard(() => _prefs.setString(AppConstants.kAuthToken, token));

  @override
  Future<String?> getToken() async =>
      _guard(() => _prefs.getString(AppConstants.kAuthToken));

  @override
  Future<void> clearToken() async =>
      _guard(() => _prefs.remove(AppConstants.kAuthToken));

  @override
  Future<void> saveUserJson(String json) async =>
      _guard(() => _prefs.setString(AppConstants.kUserJson, json));

  @override
  Future<String?> getUserJson() async =>
      _guard(() => _prefs.getString(AppConstants.kUserJson));

  @override
  Future<void> clearUserJson() async =>
      _guard(() => _prefs.remove(AppConstants.kUserJson));

  @override
  Future<void> saveLanguageCode(String code) async =>
      _guard(() => _prefs.setString(AppConstants.kLanguageCode, code));

  @override
  Future<String?> getLanguageCode() async =>
      _guard(() => _prefs.getString(AppConstants.kLanguageCode));

  @override
  Future<void> saveThemeMode(String mode) async =>
      _guard(() => _prefs.setString(AppConstants.kThemeMode, mode));

  @override
  Future<String?> getThemeMode() async =>
      _guard(() => _prefs.getString(AppConstants.kThemeMode));

  @override
  Future<void> setOnboardingDone(bool value) async =>
      _guard(() => _prefs.setBool(AppConstants.kOnboardingDone, value));

  @override
  Future<bool> isOnboardingDone() async =>
      _guard(() => _prefs.getBool(AppConstants.kOnboardingDone) ?? false);

  @override
  Future<void> clearAll() async => _guard(() => _prefs.clear());
}
