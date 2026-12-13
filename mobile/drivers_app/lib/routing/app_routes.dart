/// Every path in the app, in one place.
///
/// String literals scattered through call sites are how a route table and the
/// code that navigates it drift apart: a typo in a path string is a runtime
/// 404, while a typo here is a compile error at every use.
abstract final class AppRoutes {
  /// The launch route, and the only one: the drivers list.
  static const String drivers = '/';
}
