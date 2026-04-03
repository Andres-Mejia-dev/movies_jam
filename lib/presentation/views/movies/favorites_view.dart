import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movies_jam/presentation/providers/storage/favorite_movies_provider.dart';
import 'package:movies_jam/presentation/widgets/movies/movies_masonry.dart';

//* ---------------------------- Vista de Favoritos ---------------------------
class FavoritesView extends ConsumerStatefulWidget {
  const FavoritesView({super.key});

  @override
  ConsumerState<FavoritesView> createState() => _FavoritesViewState();
}

// Estado de la vista de favoritos, aquí es donde se carga la lista de películas
// favoritas desde el proveedor y se muestra en un widget personalizado de tipo Masonry,
// si no hay películas favoritas se muestra un mensaje indicando que no hay películas favoritas
class _FavoritesViewState extends ConsumerState<FavoritesView> {
  @override
  void initState() {
    ref.read(favoriteMoviesProvider.notifier).loadNextPage();
    super.initState();
  }

  // Si la lista de películas favoritas está vacía, se muestra un mensaje indicando
  // que no hay películas favoritas, de lo contrario se muestra el widget de tipo Masonry
  @override
  Widget build(BuildContext context) {
    final favoriteMovies = ref.watch(favoriteMoviesProvider);
    final myMovieList = favoriteMovies.values.toList();

    final colorPrimary = Theme.of(context).colorScheme.primary;

    if (myMovieList.isEmpty) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.favorite_border, size: 100, color: colorPrimary),
              const Text('No tienes películas favoritas'),
            ],
          ),
        ),
      );
    }

    // Si hay películas favoritas, se muestra el widget de tipo Masonry con la lista de películas favoritas y un callback para cargar la siguiente página de películas favoritas cuando se acerca al final de la lista
    return Scaffold(
      body: MoviesMasonry(
        movies: myMovieList,
        loadNextPage: () =>
            ref.read(favoriteMoviesProvider.notifier).loadNextPage(),
      ),
    );
  }
}
