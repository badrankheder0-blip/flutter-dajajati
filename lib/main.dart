import 'package:flutter/material.dart';

import 'app/app.dart';
import 'di/di_locator.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await setupLocator();

  runApp(const MyApp());
}
