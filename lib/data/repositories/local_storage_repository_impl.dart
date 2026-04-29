import '../../../domain/repositories/local_storage_repository.dart';
import '../../datasources/local/local_storage_datasource.dart';

class LocalStorageRepositoryImpl implements LocalStorageRepository {
  final LocalStorageDataSource _ds;
  const LocalStorageRepositoryImpl(this._ds);

  @override Future<void> saveToken(String token) => _ds.saveToken(token);
  @override Future<String?> getToken() => _ds.getToken();
  @override Future<void> clearToken() => _ds.clearToken();
  @override Future<void> saveUserJson(String json) => _ds.saveUserJson(json);
  @override Future<String?> getUserJson() => _ds.getUserJson();
  @override Future<void> clearUserJson() => _ds.clearUserJson();
  @override Future<void> saveLanguageCode(String code) => _ds.saveLanguageCode(code);
  @override Future<String?> getLanguageCode() => _ds.getLanguageCode();
  @override Future<void> saveThemeMode(String mode) => _ds.saveThemeMode(mode);
  @override Future<String?> getThemeMode() => _ds.getThemeMode();
  @override Future<void> setOnboardingDone(bool value) => _ds.setOnboardingDone(value);
  @override Future<bool> isOnboardingDone() => _ds.isOnboardingDone();
  @override Future<void> clearAll() => _ds.clearAll();
}
