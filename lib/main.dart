import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:solarcast_frontend/modules/routes/routes.dart';

void main() {
  runApp(
    ProviderScope(
      child: DevicePreview(
        enabled: true, // Set to false to disable
        builder: (context) => const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      builder: DevicePreview.appBuilder, // Enables preview
      locale: DevicePreview.locale(context), // Set locale
      debugShowCheckedModeBanner: false,
      routerConfig: router,
    );
  }
}
