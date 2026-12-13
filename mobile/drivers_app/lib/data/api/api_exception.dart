/// Everything the API layer throws.
/// Every message here is user-facing: repositories carry it into `AppFailure`.
sealed class ApiException implements Exception {
  const ApiException(this.message);

  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

/// No HTTP response came back at all — airplane mode, a dead server, DNS, or a
/// timeout.
final class NetworkException extends ApiException {
  const NetworkException([
    super.message = 'Could not reach the server. Check your connection.',
  ]);
}

/// A 2xx response whose body was not the shape the client expects — malformed
/// JSON, or a missing required field. Separated from [NetworkException] so a
/// contract drift between backend and app is never reported as a connection
/// problem.
final class MalformedResponseException extends ApiException {
  const MalformedResponseException([
    super.message = 'The server sent a response the app could not read.',
  ]);
}

/// The server answered, with a status outside 2xx. [message] is the error
/// body's `detail`.
final class ApiStatusException extends ApiException {
  const ApiStatusException({required this.statusCode, required String message})
    : super(message);

  final int statusCode;
}

/// Turns a decoded error body into a message.
///
/// The backend's own errors arrive as `{code, message, detail}` with `detail`
/// repeating `message` (`backend/src/drivers_app/responses/base.py`), and
/// FastAPI's request validation as a `detail` list of `{loc, msg, type}`
/// objects, so both shapes have to be handled or a validation error surfaces as
/// `Instance of '_Map'`.
ApiStatusException apiStatusException(int statusCode, Object? body) {
  final detail = body is Map<String, Object?> ? body['detail'] : null;

  if (detail is String && detail.isNotEmpty) {
    return ApiStatusException(statusCode: statusCode, message: detail);
  }

  if (detail is List) {
    final messages = <String>[];

    for (final entry in detail) {
      if (entry is! Map) continue;
      final message = entry['msg'];
      if (message is! String) continue;
      messages.add(message);
    }

    if (messages.isNotEmpty) {
      return ApiStatusException(
        statusCode: statusCode,
        message: messages.join('\n'),
      );
    }
  }

  return ApiStatusException(
    statusCode: statusCode,
    message: _fallbackMessage(statusCode),
  );
}

String _fallbackMessage(int statusCode) => switch (statusCode) {
  404 => 'Not found.',
  >= 500 => 'The server had a problem. Try again in a moment.',
  _ => 'Something went wrong. Try again.',
};
