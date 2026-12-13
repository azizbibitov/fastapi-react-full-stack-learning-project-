import 'package:flutter/widgets.dart';

import 'core/app_config.dart';
import 'data/api/api_client.dart';
import 'data/api/drivers_api.dart';
import 'data/drivers/drivers_repository.dart';

/// The app's composition root: every repository, built once and handed down
///.
///
/// There is no service locator and no dependency-injection package — the object
/// graph is small enough to read in one screen, and building it explicitly is
/// what lets a test swap in a fake HTTP client without touching the widgets.
class AppServices {
  AppServices({required this.client, required this.drivers});

  /// The production graph, pointed at [AppConfig.current].
  factory AppServices.production() {
    final client = ApiClient(baseUrl: AppConfig.current.apiBaseUrl);
    return AppServices(
      client: client,
      drivers: DriversRepository(DriversApi(client)),
    );
  }

  final ApiClient client;

  /// The drivers list, which the one screen renders.
  final DriversRepository drivers;

  void dispose() => client.close();
}

/// Publishes [AppServices] to the tree.
class AppServicesScope extends InheritedWidget {
  const AppServicesScope({
    super.key,
    required this.services,
    required super.child,
  });

  final AppServices services;

  static AppServices of(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<AppServicesScope>();
    assert(scope != null, 'No AppServicesScope found in the widget tree');
    return scope!.services;
  }

  @override
  bool updateShouldNotify(covariant AppServicesScope oldWidget) =>
      services != oldWidget.services;
}
