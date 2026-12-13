import 'package:flutter/foundation.dart'
    show ErrorDescription, FlutterError, FlutterErrorDetails;

/// The app's logging surface.
///
/// Call sites say what happened; where it goes is decided here, so pointing the
/// app at a crash reporter is a change to this file rather than to every caller.
abstract final class AppLogger {
  static const String _name = 'drivers app';

  /// An error the app recovered from instead of surfacing to the user.
  ///
  /// [during] completes "failed while ...", so it reads as a participle:
  /// `'reading a server response'`. It is what tells two call sites apart when
  /// both of them fall back to the same value.
  static void error(
    Object error,
    StackTrace stackTrace, {
    required String during,
  }) => FlutterError.reportError(
    FlutterErrorDetails(
      exception: error,
      stack: stackTrace,
      library: _name,
      context: ErrorDescription(during),
    ),
  );
}
