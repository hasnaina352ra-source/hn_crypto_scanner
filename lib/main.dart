import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'background/background_bridge.dart';
import 'background/service_config.dart';
import 'notifications/notification_payload.dart';
import 'notifications/notification_service.dart';
import 'ui/deep_links.dart';
import 'ui/screens/home_shell.dart';
import 'ui/theme.dart';

late BackgroundBridge bridge;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await NotificationService.instance.init(
    onForegroundTap: (resp) =>
        AppDeepLinks.handle(NotificationPayload.decode(resp.payload)),
  );
  await NotificationService.instance.requestNotificationPermission();

  final service = await configureBackgroundService();
  bridge = BackgroundBridge(service)..start();

  final launch = await NotificationService.instance.launchPayload();
  AppDeepLinks.pending = NotificationPayload.decode(launch);

  runApp(const ScannerApp());
}

class ScannerApp extends StatelessWidget {
  const ScannerApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HN Crypto Scanner',
      debugShowCheckedModeBanner: false,
      theme: buildScannerTheme(),
      navigatorKey: AppDeepLinks.navigatorKey,
      home: const HomeShell(),
    );
  }
}
