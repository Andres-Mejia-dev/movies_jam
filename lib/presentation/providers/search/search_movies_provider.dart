import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:movies_jam/domain/entities/movie.dart';
import 'package:movies_jam/presentation/providers/providers.dart';

/// Ejecuta el search de las peliculas
final searchQueryProvider = StateProvider<String>((ref) => '');

// Proveedor que busca las peliculas y guarda el estado de las mismas
final searchedMoviesProvider =
    StateNotifierProvider<SearchedMoviesNotifier, List<Movie>>((ref) {
      final movieRepository = ref.read(movieRepositoryProvider);

      // Se inyecta la dependencia del repositorio de peliculas
      return SearchedMoviesNotifier(
        searchMovies: movieRepository.searchMovies,
        ref: ref,
      );
    });

/* ------------------- Notifier para buscar las peliculas ------------------- */
typedef SearchMoviesCallback = Future<List<Movie>> Function(String query);

// Se crea un notifier para buscar las peliculas
class SearchedMoviesNotifier extends StateNotifier<List<Movie>> {
  final SearchMoviesCallback searchMovies;
  final Ref ref;

  // Se inicializa el notifier con una lista vacia de peliculas
  SearchedMoviesNotifier({required this.searchMovies, required this.ref})
    : super([]);

  // Se busca las peliculas por query y se actualiza el estado
  Future<List<Movie>> searchMoviesByQuery(String query) async {
    final List<Movie> movies = await searchMovies(query);
    ref.read(searchQueryProvider.notifier).update((state) => query);
    state = movies;
    return movies;
  }
}
