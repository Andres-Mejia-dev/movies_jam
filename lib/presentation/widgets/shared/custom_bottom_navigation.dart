import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:convex_bottom_bar/convex_bottom_bar.dart';

// Widget personalizado para la barra de navegación inferior, con tres opciones: Inicio, Categorias y Favoritos
class CustomBottomNavigation extends StatelessWidget {
  final int currentIndex;

  const CustomBottomNavigation({super.key, required this.currentIndex});

  void onItemTapped(BuildContext context, int index) {
    switch (index) {
      case 0:
        context.go('/home/0');
        break;
      case 1:
        context.go('/home/1');
        break;
      case 2:
        context.go('/home/2');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ConvexAppBar(
      style: TabStyle.reactCircle,
      backgroundColor: Colors.white, // Color de fondo de la barra
      activeColor: const Color(0xD2280AFF), // Color del icono activo
      color: Colors.black54, // Color de los iconos inactivos

      initialActiveIndex: currentIndex,
      onTap: (int i) => onItemTapped(context, i),
      items: const [
        TabItem(icon: Icons.home_filled, title: 'Inicio'),
        TabItem(icon: Icons.label_outlined, title: 'Categorias'),

        TabItem(icon: Icons.favorite_outline, title: 'Favoritos'),
      ],
    );
  }
}
