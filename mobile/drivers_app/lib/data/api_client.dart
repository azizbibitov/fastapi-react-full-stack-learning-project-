import 'dart:convert';

import 'package:http/http.dart' as http;

/// On a phone: `fvm flutter run --dart-define=API_BASE_URL=http://<mac-ip>:8000/api/v1`.
const _baseUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: 'http://localhost:8000/api/v1',
);

/// A request that failed, with a message ready to show.
class ApiException implements Exception {
  const ApiException(this.message);

  final String message;
}

/// The single HTTP entry point: sends JSON, returns decoded JSON.
class ApiClient {
  final _http = http.Client();

  Future<Object?> get(String path) => _send('GET', path);

  Future<Object?> post(String path, Object body) => _send('POST', path, body);

  Future<Object?> patch(String path, Object body) => _send('PATCH', path, body);

  Future<Object?> delete(String path) => _send('DELETE', path);

  Future<Object?> _send(String method, String path, [Object? body]) async {
    final request = http.Request(method, Uri.parse('$_baseUrl$path'));
    if (body != null) {
      request.headers['Content-Type'] = 'application/json';
      request.body = jsonEncode(body);
    }
    final http.Response response;
    try {
      response = await http.Response.fromStream(await _http.send(request));
    } on http.ClientException {
      throw const ApiException(
        'Could not reach the server. Check your connection.',
      );
    }
    final decoded = response.body.isEmpty ? null : jsonDecode(response.body);
    if (response.statusCode >= 400) throw ApiException(_errorText(decoded));
    return decoded;
  }
}

/// FastAPI sends `detail` as a string, or as a list of `{msg}` for a
/// validation error.
String _errorText(Object? body) {
  final detail = body is Map ? body['detail'] : null;
  if (detail is String) return detail;
  if (detail is List) {
    return detail.map((item) => item is Map ? item['msg'] : item).join('\n');
  }
  return 'Something went wrong. Try again.';
}
