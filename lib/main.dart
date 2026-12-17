import 'package:flutter/material.dart';

import 'app.dart';
import 'core/config/app_info.dart';
import 'core/storage/app_storage.dart';
import 'shared/utils/analytics.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await AppStorage.load();

  startAnalytics(AppInfo.goatCounterCode);

  runApp(
    const JobberStarterPackApp(),
  );
}
