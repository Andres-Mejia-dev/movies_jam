import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Configurar las variables de entorno
class Environment {
  static String theMovieDbKey =
      dotenv.env['THE_MOVIEDB_KEY'] ?? 'No Hay Api Key';
}
