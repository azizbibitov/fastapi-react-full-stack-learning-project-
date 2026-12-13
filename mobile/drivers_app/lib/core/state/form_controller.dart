import 'package:flutter/foundation.dart';

import '../../domain/failure.dart';
import '../app_logger.dart';
import 'submission.dart';

/// Shared plumbing for a screen that runs one request at a time: the submission
/// state, and a [notify] that survives the screen being popped mid-request
///.
///
/// A screen can be left while its request is still open, and a
/// `ChangeNotifier` that notifies after `dispose` throws. Guarding it once here
/// is what lets the subclasses read as straight-line code.
abstract class FormController extends ChangeNotifier {
  Submission _submission = const SubmissionIdle();
  bool _disposed = false;

  Submission get submission => _submission;
  bool get busy => _submission.isRunning;

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  @protected
  void notify() {
    if (_disposed) return;
    notifyListeners();
  }

  @protected
  void setSubmission(Submission value) {
    _submission = value;
    notify();
  }

  /// Runs [action] as this screen's single submission, translating a thrown
  /// [AppFailure] into [SubmissionFailed].
  @protected
  Future<void> run(Future<Submission> Function() action) async {
    if (busy) return;
    setSubmission(const SubmissionRunning());

    try {
      final result = await action();
      setSubmission(result);
    } on AppFailure catch (failure) {
      setSubmission(SubmissionFailed(failure));
    } catch (error, stackTrace) {
      AppLogger.error(error, stackTrace, during: 'running $runtimeType');
      setSubmission(const SubmissionFailed(AppFailure.unexpected));
    }
  }
}
