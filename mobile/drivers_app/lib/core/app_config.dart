/// Build-time configuration.
///
/// Nothing here is read from a file or a network call at runtime: every value is
/// baked in by the compiler, so a build cannot be pointed somewhere else after
/// the fact.
///
/// There are no flavours: this app has no stage or production server, so the
/// default is the backend on this machine.
///
/// ```bash
/// fvm flutter run --dart-define-from-file=config/local.json
/// ```
class AppConfig {
  const AppConfig({required this.apiBaseUrl});

  /// The backend on this machine, as `backend/` runs it.
  static const String defaultApiBaseUrl = 'http://localhost:8000/api/v1';

  /// The API root, `/api/v1` prefix included. Paths passed to `ApiClient` are
  /// relative to it (`/drivers`).
  ///
  /// Overridable with `--dart-define-from-file=config/local.json` or
  /// `--dart-define=DRIVERS_API_BASE_URL=...`. `localhost` resolves inside the
  /// device, so it works on the iOS simulator and not on the Android emulator —
  /// see `config/README.md`.
  static const AppConfig current = AppConfig(
    apiBaseUrl: String.fromEnvironment(
      'DRIVERS_API_BASE_URL',
      defaultValue: defaultApiBaseUrl,
    ),
  );

  final String apiBaseUrl;
}
