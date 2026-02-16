import 'package:flutter/material.dart';

import 'package:movies_jam/router/app_router.dart';
import 'package:movies_jam/theme/app_theme.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: appRouter, // Usa el router configurado
      debugShowCheckedModeBanner: false,
      theme: AppTheme()
          .getTheme(), // Usa AppTheme para obtener el tema de colores
    );
  }
}
