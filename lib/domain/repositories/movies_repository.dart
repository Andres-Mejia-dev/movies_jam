import 'package:movies_jam/domain/entities/movie.dart';

// Clase que representa un repositorio de peliculas
abstract class MoviesRepository {
  Future<List<Movie>> getNowPlaying({int page = 1});
  Future<List<Movie>> getPopular({int page = 1});
  Future<List<Movie>> getTopRated({int page = 1});
  Future<List<Movie>> getUpcoming({int page = 1});

  Future<Movie> getMovieById(String id);
  Future<List<Movie>> searchMovies(String query);
}
