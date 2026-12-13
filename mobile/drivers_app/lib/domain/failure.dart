/// What went wrong, in terms the presentation layer can act on.
///
/// The data layer's `ApiException` carries HTTP status codes, which is the wrong
/// vocabulary for a screen — and importing it into `features/` puts a transport
/// detail in the widget tree. Repositories translate at the boundary so a screen
/// only ever sees this.
class AppFailure implements Exception {
  const AppFailure(this.kind, this.message);

  static const unexpected = AppFailure(AppFailureKind.unexpected, '');

  final AppFailureKind kind;

  /// Ready to show. Where the server sent a usable message it is that message,
  /// so wording stays consistent with the web app.
  final String message;

  @override
  String toString() => 'AppFailure(${kind.name}): $message';
}

enum AppFailureKind {
  /// No response at all — no signal, dead server, timeout.
  offline,

  /// The request was rejected on its contents — an empty name, an unknown id.
  invalid,

  /// Any other error status: a 5xx, or one the app has no kind for.
  server,

  /// The server answered, but with a body this app version could not read.
  malformedResponse,

  /// A bug in the app rather than anything the server or the user did.
  unexpected,
}
