/// Every path the app calls, relative to the API base, in one place.
abstract final class AppApiPaths {
  static const String drivers = '/drivers';
  static String driver(int id) => '$drivers/$id';
}
