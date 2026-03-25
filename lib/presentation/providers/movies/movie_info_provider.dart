//* ------------------------------- Cache local ------------------------------ */

import 'package:flutter_riverpod/legacy.dart';
import 'package:movies_jam/domain/entities/movie.dart';
import 'package:movies_jam/presentation/providers/providers.dart';

/* ------- Este provider va a cachear las peliculas que se han cargado ------ */
/* El state notifier va a ser un mapa donde la llave es el id de la pelicula y el valor es la pelicula en si*/
final movieInfoProvider =
    StateNotifierProvider<MovieMapNotifier, Map<String, Movie>>((ref) {
      // Obtengo la implementacion del repositorio
      final movieRepository = ref.watch(movieRepositoryProvider);
      return MovieMapNotifier(
        getMovie: movieRepository.getMovieById,
      ); // Le paso la funcion que me permite obtener una pelicula por su id
    });

typedef GetMovieCallBack = Future<Movie> Function(String movieId);

// NOTA: El state notifier es un objeto que nos permite manejar el estado de un provider, en este caso el estado es un mapa
// donde la llave es el id de la pelicula y el valor es la pelicula en si
class MovieMapNotifier extends StateNotifier<Map<String, Movie>> {
  final GetMovieCallBack getMovie;

  MovieMapNotifier({required this.getMovie}) : super({});

  // Este metodo carga una pelicula por su id
  Future<void> loadMovie(String movieId) async {
    if (state[movieId] != null) return;
    final movie = await getMovie(movieId);
    state = {...state, movieId: movie};
  }
}
