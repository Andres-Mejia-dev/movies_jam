import 'package:flutter_riverpod/legacy.dart';
import 'package:movies_jam/domain/entities/movie.dart';
import 'package:movies_jam/presentation/providers/movies/movies_repository_provider.dart';

// el provider se encarga de llamar a la api y traer los datos, el notifier se encarga de manejar el estado de la lista de peliculas
final nowPlayingMoviesProvider =
    StateNotifierProvider<MoviesNotifier, List<Movie>>((ref) {
      final fetchMoreMovies = ref
          .watch(
            movieRepositoryProvider,
          ) // llamar al provider que tiene la instancia del repositorio
          .getNowPlaying; // llamar a la api
      return MoviesNotifier(
        fetchMoreMovies: fetchMoreMovies,
      ); // pasar la funcion que llama a la api al notifier
    });

//*------------------------------------------------------------
final popularMoviesProvider =
    StateNotifierProvider<MoviesNotifier, List<Movie>>((ref) {
      final fetchMoreMovies = ref
          .watch(
            movieRepositoryProvider,
          ) // llamar al provider que tiene la instancia del repositorio
          .getPopular; // llamar a la api
      return MoviesNotifier(
        fetchMoreMovies: fetchMoreMovies,
      ); // pasar la funcion que llama a la api al notifier
    });

//*------------------------------------------------------------
final topRatedMoviesProvider =
    StateNotifierProvider<MoviesNotifier, List<Movie>>((ref) {
      final fetchMoreMovies = ref
          .watch(
            movieRepositoryProvider,
          ) // llamar al provider que tiene la instancia del repositorio
          .getTopRated; // llamar a la api
      return MoviesNotifier(
        fetchMoreMovies: fetchMoreMovies,
      ); // pasar la funcion que llama a la api al notifier
    });

//*------------------------------------------------------------
final upcomingMoviesProvider =
    StateNotifierProvider<MoviesNotifier, List<Movie>>((ref) {
      final fetchMoreMovies = ref
          .watch(
            movieRepositoryProvider,
          ) // llamar al provider que tiene la instancia del repositorio
          .getUpcoming; // llamar a la api
      return MoviesNotifier(
        fetchMoreMovies: fetchMoreMovies,
      ); // pasar la funcion que llama a la api al notifier
    });

typedef MoviesCallback =
    Future<List<Movie>> Function({
      int page,
    }); // definir un tipo de funcion que recibe un parametro opcional page y devuelve una lista de peliculas, esto es para poder pasar la funcion que llama a la api al notifier y asi poder llamar a la api desde el notifier

// el notifier se encarga de manejar el estado de la lista de peliculas, el provider se encarga de llamar a la api y traer los datos, el notifier se encarga de manejar el estado de la lista de peliculas
class MoviesNotifier extends StateNotifier<List<Movie>> {
  int currentPage = 0;
  bool isLoading = false;
  MoviesCallback fetchMoreMovies;

  MoviesNotifier({required this.fetchMoreMovies})
    : super([]); // inicializar el estado con una lista vacia
  Future<void> loadNextPage() async {
    // Si ya se esta cargando la siguiente pagina, no hacer nada para evitar llamadas multiples a la api
    if (isLoading) return;
    isLoading = true;
    currentPage++; // llamar a la api
    final List<Movie> movies = await fetchMoreMovies(
      page: currentPage,
    ); // esperar a que la api responda y guardar la lista de peliculas en una variable
    state = [
      ...state,
      ...movies,
    ]; // concatenar la lista de peliculas que ya teniamos con las nuevas peliculas
    await Future.delayed(
      const Duration(milliseconds: 300),
    ); // simular un delay para ver el efecto de carga
    isLoading = false; // indicar que ya no se esta cargando la siguiente pagina
  }
}
