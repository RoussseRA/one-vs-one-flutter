/// Contract for local persistence operations (SharedPreferences wrapper).
abstract interface class LocalStorageRepository {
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
