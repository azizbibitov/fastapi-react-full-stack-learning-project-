import 'package:flutter/foundation.dart' show immutable;

import '../../domain/failure.dart';

/// Where one submission has got to.
///
/// Replaces a `isLoading` / `error` pair, which could describe states that
/// cannot happen — loading *and* failed — and had to be cleared by hand on
/// every transition. A sealed type makes the impossible combinations
/// unrepresentable and lets a screen switch over exactly the cases that exist.
///
/// All four are declared here because Dart requires a sealed hierarchy to live
/// in one library; that is also what makes those switches exhaustive.
@immutable
sealed class Submission {
  const Submission();

  bool get isRunning => this is SubmissionRunning;

  /// The failure to show, or null. Saves every caller a cast.
  AppFailure? get failure => null;
}

/// Nothing sent yet, or the last attempt was cleared.
final class SubmissionIdle extends Submission {
  const SubmissionIdle();
}

final class SubmissionRunning extends Submission {
  const SubmissionRunning();
}

final class SubmissionFailed extends Submission {
  const SubmissionFailed(this.failure);

  @override
  final AppFailure failure;
}

final class SubmissionSucceeded extends Submission {
  const SubmissionSucceeded();
}
