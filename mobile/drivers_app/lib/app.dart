import 'package:flutter/material.dart' show Colors, MaterialApp, ThemeData;
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import 'app_services.dart';
import 'l10n/l10n.dart';
import 'routing/app_router.dart';

/// The app's root widget. `MaterialApp.router` is the
/// host and hands routing to `go_router`.
class DriversApp extends StatefulWidget {
  const DriversApp({super.key, required this.services});

  final AppServices services;

  @override
  State<DriversApp> createState() => _DriversAppState();
}

class _DriversAppState extends State<DriversApp> {
  late final GoRouter _router = buildRouter();

  @override
  Widget build(BuildContext context) => AppServicesScope(
    services: widget.services,
    child: MaterialApp.router(
      onGenerateTitle: (context) => context.l10n.appTitle,
      localizationsDelegates: AppL10n.localizationsDelegates,
      supportedLocales: AppL10n.supportedLocales,
      theme: ThemeData(colorSchemeSeed: Colors.blue),
      routerConfig: _router,
    ),
  );
}
