import 'package:flutter/material.dart'
    show
        Icon,
        IconButton,
        Icons,
        ScaffoldMessenger,
        SnackBar,
        SnackBarBehavior,
        Theme;
import 'package:flutter/widgets.dart';

import '../../domain/failure.dart';
import '../../l10n/failure_text.dart';
import '../../l10n/l10n.dart';

/// Transient, dismissible snackbars for the outcome of a submit.
abstract final class AppSnackbarManager {
  static void showError(BuildContext context, String message) => _show(
    context,
    message,
    Icons.warning_amber_rounded,
    Theme.of(context).colorScheme.error,
  );

  static void showFailure(BuildContext context, AppFailure failure) =>
      showError(context, failure.text(context.l10n));

  static void _show(
    BuildContext context,
    String message,
    IconData icon,
    Color tone,
  ) {
    final colors = Theme.of(context).colorScheme;
    final messenger = ScaffoldMessenger.of(context);

    messenger
      // One at a time: a second submit replaces the first rather than queueing
      // behind it.
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          // A light elevation, not the default: its GPU-drawn shadow animates in
          // smoothly, where a blurred BoxShadow re-rasterises every frame of the
          // slide and drops them.
          elevation: 3,
          backgroundColor: colors.surfaceContainerHigh,
          // A tap anywhere else dismisses it too, as a toast the user has read.
          content: TapRegion(
            onTapOutside: (_) => messenger.hideCurrentSnackBar(),
            child: Row(
              children: [
                Icon(icon, size: 18, color: tone),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(message, style: TextStyle(color: tone)),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  tooltip: context.l10n.actionClose,
                  color: colors.onSurfaceVariant,
                  onPressed: messenger.hideCurrentSnackBar,
                ),
              ],
            ),
          ),
        ),
      );
  }
}
