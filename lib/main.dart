import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:movies_jam/config/router/app_router.dart';
import 'package:movies_jam/config/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(
    fileName: ".env",
  ); // Carga las variables de entorno desde el archivo .env
  runApp(
    const ProviderScope(child: MainApp()),
  ); // Envuelve la aplicación con ProviderScope para usar Riverpod
}

// Widget principal de la aplicación, aquí se configura el router y el tema de colores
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
