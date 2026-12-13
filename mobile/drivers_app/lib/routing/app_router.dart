import 'package:flutter/cupertino.dart' show CupertinoPage;
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../features/drivers/drivers_screen.dart';
import 'app_routes.dart';

/// The app's one route table.
GoRouter buildRouter() => GoRouter(
  initialLocation: AppRoutes.drivers,
  routes: [
    GoRoute(
      path: AppRoutes.drivers,
      pageBuilder: _page((context, state) => const DriversScreen()),
    ),
  ],
);

/// A `CupertinoPage` for every route: the horizontal slide reads
/// as "deeper into the same thing", and it brings the edge-swipe-back gesture
/// with it on both platforms.
Page<T> Function(BuildContext, GoRouterState) _page<T>(
  Widget Function(BuildContext, GoRouterState) builder,
) =>
    (context, state) =>
        CupertinoPage<T>(key: state.pageKey, child: builder(context, state));
