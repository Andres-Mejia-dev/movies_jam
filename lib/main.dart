import 'package:flutter/material.dart';

import 'package:movies_jam/config/router/app_router.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'package:movies_jam/config/theme/app_theme.dart';

Future<void> main() async {
  await dotenv.load(
    fileName: ".env",
  ); // Carga las variables de entorno desde el archivo .env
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
