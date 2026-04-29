/// Authentication state of the current session.
enum AuthStatus {
  /// Not yet determined (app just launched).
  unknown,

  /// User has a valid session.
  authenticated,

  /// No active session.
  unauthenticated,
}
