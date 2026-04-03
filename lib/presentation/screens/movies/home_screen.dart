//* --------------------------- Pantalla principal --------------------------- */

import 'package:flutter/material.dart';
import 'package:movies_jam/presentation/views/views.dart';
import 'package:movies_jam/presentation/widgets/widgets.dart';

// Pantalla principal de la app
class HomeScreen extends StatelessWidget {
  static const name = 'home-screen';
  final int pageIndex;

  const HomeScreen({super.key, required this.pageIndex});

  final viewRoutes = const <Widget>[HomeView(), SizedBox(), FavoritesView()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // IndexedStack es un widget que muestra solo un hijo a la vez, el que se encuentra en el índice especificado
      // En este caso, se muestra la vista correspondiente al índice seleccionado en la barra de navegación inferior
      // El índice se obtiene del parámetro pageIndex, que se pasa al constructor de HomeScreen
      body: IndexedStack(index: pageIndex, children: viewRoutes),
      bottomNavigationBar: CustomBottomNavigation(currentIndex: pageIndex),
    );
  }
}
