import '../domain/failure.dart';
import 'app_localizations.dart';

/// A failure as the person reads it.
extension AppFailureText on AppFailure {
  String text(AppL10n l10n) => switch (kind) {
    AppFailureKind.unexpected => l10n.failureUnexpected,
    _ => message,
  };
}
