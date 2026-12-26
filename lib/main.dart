import 'package:flutter/material.dart';

import 'app/masroofy_app.dart';
import 'core/di/service_locator.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initServiceLocator();
  runApp(const MasroofyApp());
}
