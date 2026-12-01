import 'package:flutter/material.dart';

import 'app.dart';
import 'core/storage/app_storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await AppStorage.load();

  runApp(
    const JobberStarterPackApp(),
  );
}
