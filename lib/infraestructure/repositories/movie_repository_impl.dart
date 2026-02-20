// llamar a datasource y el datasource llama a los metodos

import 'package:movies_jam/domain/datasources/movies_datasource.dart';
import 'package:movies_jam/domain/entities/movie.dart';
import 'package:movies_jam/domain/repositories/movies_repository.dart';

class MovieRepositoryImpl extends MoviesRepository {
  final MoviesDatasource datasource;
  MovieRepositoryImpl(this.datasource);

  @override
  Future<List<Movie>> getNowPlaying({int page = 1}) {
    return datasource.getNowPlaying(page: page);
  }
}
