import 'package:flutter_riverpod/legacy.dart';
import 'package:movies_jam/domain/entities/movie.dart';
import 'package:movies_jam/domain/repositories/local_storage_repository.dart';
import 'package:movies_jam/presentation/providers/storage/local_storage_provider.dart';

//* ----------- Provider para cargar las peliculas favoritas del usuario ---------- /
final favoriteMoviesProvider = StateNotifierProvider((ref) {
  final localStorageRepository = ref.watch(localStorageRepositoryProvider);

  return StorageMoviesNotifier(localStorageRepository: localStorageRepository);
});

// ----------- Notifier para cargar las peliculas favoritas del usuario ---------- /
class StorageMoviesNotifier extends StateNotifier<Map<int, Movie>> {
  int page = 0;
  final LocalStorageRepository localStorageRepository;

  StorageMoviesNotifier({required this.localStorageRepository}) : super({});

  // ----------- Carga la siguiente pagina de peliculas favoritas del usuario ---------- /
  Future<List<Movie>> loadNextPage() async {
    final movies = await localStorageRepository.loadFavoriteMovies(
      limit: 10,
      offset: page * 10,
    );
    page++;

    final tempMovies = <int, Movie>{};

    for (final movie in movies) {
      tempMovies[movie.id] = movie;
    }

    state = {...state, ...tempMovies};

    return movies;
  }

  // ----------- Agrega o elimina una pelicula de los favoritos ---------- /
  Future<void> toggleFavoriteMovie(Movie movie) async {
    final isFavorite = await localStorageRepository.isFavoriteMovie(movie.id);
    await localStorageRepository.toggleFavoriteMovie(movie);

    if (isFavorite) {
      state.remove(movie.id);
      state = {...state};
      return;
    }
    state = {...state, movie.id: movie};
  }
}
