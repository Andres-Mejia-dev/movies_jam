import 'package:movies_jam/domain/datasources/local_storage_datasource.dart';
import 'package:movies_jam/domain/entities/movie.dart';
import 'package:movies_jam/domain/repositories/local_storage_repository.dart';

//* --------- Implementación del repositorio local de almacenamiento. -------- */
/// Implementación de LocalStorageRepository que utiliza un LocalStorageDataSource para interactuar con la base de datos local.
/// Este repositorio actúa como una capa de abstracción entre la lógica de negocio y la fuente de datos,
/// permitiendo que la lógica de negocio no dependa directamente de cómo se almacenan los datos.
class LocalStorageRepositoryImpl extends LocalStorageRepository {
  final LocalStorageDataSource dataSource;

  LocalStorageRepositoryImpl(this.dataSource);

  @override
  Future<bool> isFavoriteMovie(int movieId) {
    return dataSource.isFavoriteMovie(movieId);
  }

  @override
  Future<List<Movie>> loadFavoriteMovies({int limit = 10, int offset = 0}) {
    return dataSource.loadFavoriteMovies(limit: limit, offset: offset);
  }

  @override
  Future<void> toggleFavoriteMovie(Movie movie) {
    return dataSource.toggleFavoriteMovie(movie);
  }
}
