import 'package:flutter/material.dart';
import 'package:movies_jam/config/constants/environment.dart';

// Pantalla principal de la app
class HomeScreen extends StatelessWidget {
  // Esta el nombre de la ruta para poder navegar a esta pantalla
  static const routeName = 'home-screen';

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Usamos el Environment para obtener la key de la api
    return Scaffold(body: Center(child: Text(Environment.theMovieDbKey)));
  }
}
