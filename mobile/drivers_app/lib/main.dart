import 'package:flutter/material.dart';

import 'data/api_client.dart';
import 'data/drivers_api.dart';
import 'features/drivers/drivers_controller.dart';
import 'features/drivers/drivers_screen.dart';

void main() {
  runApp(
    MaterialApp(
      title: 'Drivers',
      theme: ThemeData(colorSchemeSeed: Colors.blue),
      home: DriversScreen(
        controller: DriversController(DriversApi(ApiClient())),
      ),
    ),
  );
}
