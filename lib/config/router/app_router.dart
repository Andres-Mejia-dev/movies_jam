//* ------------------------------ Definir rutas ----------------------------- */

import 'package:go_router/go_router.dart';
import 'package:movies_jam/presentation/screens/screens.dart';

// Crea un router con go_router
final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: HomeScreen.name,
      builder: (context, state) => const HomeScreen(),
      routes: [
        GoRoute(
          path: 'movie/:id',
          name: MovieScreen.name,
          builder: (context, state) {
            final movieId =
                state.pathParameters['id'] ??
                'no-id'; // Obtiene el parámetro de la ruta
            return MovieScreen(movieId: movieId);
          },
        ),
      ],
    ),
  ],
);
