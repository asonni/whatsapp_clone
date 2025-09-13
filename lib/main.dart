import 'package:flutter/material.dart';

import '../core/router/app_router.dart';

void main() {
  runApp(WhatsappApp());
}

class WhatsappApp extends StatelessWidget {
  const WhatsappApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: router,
    );
  }
}
