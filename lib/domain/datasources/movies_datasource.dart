import 'package:movies_jam/domain/entities/movie.dart';

abstract class MoviesDatasource {
  Future<List<Movie>> getPopularMovies({int page = 1});
}
