/// App-wide constants.
abstract final class AppConstants {
  // ── SharedPreferences keys ─────────────────────────────────────────
  static const kAuthToken      = 'auth_token';
  static const kUserId         = 'user_id';
  static const kUserJson       = 'user_json';
  static const kLanguageCode   = 'language_code';
  static const kThemeMode      = 'theme_mode';
  static const kOnboardingDone = 'onboarding_done';

  // ── Pagination ─────────────────────────────────────────────────────
  static const defaultPageSize = 20;

  // ── Timeouts ───────────────────────────────────────────────────────
  static const connectTimeout  = Duration(seconds: 15);
  static const receiveTimeout  = Duration(seconds: 20);

  // ── Supported locales ──────────────────────────────────────────────
  static const localeEs = 'es';
  static const localeEn = 'en';
}
