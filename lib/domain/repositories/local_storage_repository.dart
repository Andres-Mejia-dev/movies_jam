import 'package:movies_jam/domain/entities/movie.dart';

//* -------- Interfaz para el almacenamiento local de datos. -------- */
// Esta interfaz define los métodos que deben implementarse para manejar el almacenamiento local de datos relacionados
// con las películas favoritas del usuario. Incluye métodos para alternar el estado de una película
// como favorita, verificar si una película es favorita y cargar la lista de películas favoritas con paginación
abstract class LocalStorageRepository {
  Future<void> toggleFavoriteMovie(Movie movie);
  Future<bool> isFavoriteMovie(int movieId);
  Future<List<Movie>> loadFavoriteMovies({int limit = 10, int offset = 0});
}
