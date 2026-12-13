// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppL10nEn extends AppL10n {
  AppL10nEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Drivers';

  @override
  String get driversTitle => 'Drivers';

  @override
  String get driversEmptyMessage => 'No drivers yet.';

  @override
  String get driverAddTitle => 'New driver';

  @override
  String get driverNameLabel => 'Name';

  @override
  String get driverPhoneLabel => 'Phone';

  @override
  String get actionCancel => 'Cancel';

  @override
  String get actionAdd => 'Add';

  @override
  String get actionClose => 'Close';

  @override
  String get failureUnexpected => 'Something went wrong. Please try again.';
}
