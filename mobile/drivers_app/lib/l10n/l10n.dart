import 'package:flutter/widgets.dart';

import 'app_localizations.dart';

export 'app_localizations.dart' show AppL10n;

/// `context.l10n` instead of `AppL10n.of(context)!`.
///
/// The generated `of` is nullable because a tree without the delegate is
/// possible in principle. In this app it is not — the delegates are installed at
/// the root, above every screen — so the alternative is a `!` at every call
/// site. The assert says what went wrong if that ever stops being
/// true, rather than leaving a null-check failure deep inside a build method.
extension AppL10nContext on BuildContext {
  AppL10n get l10n {
    final localizations = AppL10n.of(this);
    assert(
      localizations != null,
      'No AppL10n above this context. Add AppL10n.localizationsDelegates to the '
      'app.',
    );
    return localizations!;
  }
}
