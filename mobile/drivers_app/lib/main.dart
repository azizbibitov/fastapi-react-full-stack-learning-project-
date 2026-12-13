import 'package:flutter/widgets.dart';

import 'app.dart';
import 'app_services.dart';

/// Builds the services, then starts the app.
void main() {
  final services = AppServices.production();
  runApp(DriversApp(services: services));
}
