//* ------------------------------ Definir rutas ----------------------------- */

import 'package:go_router/go_router.dart';
import 'package:movies_jam/presentation/screens/screens.dart';

// Crea un router con go_router
final appRouter = GoRouter(
  initialLocation: '/home/0',
  routes: [
    GoRoute(
      path: '/home/:page',
      name: HomeScreen.name,
      builder: (context, state) {
        final pageIndex = int.parse(
          state.pathParameters['page'] ??
              '0'.toString(), // Obtiene el parámetro de la ruta
        ); //? puede existir error porque en video tutorial usan params en lugar de pathparameters
        return HomeScreen(pageIndex: pageIndex);
      },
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
    GoRoute(path: '/', redirect: (_, _) => '/home/0'),
  ],
);
