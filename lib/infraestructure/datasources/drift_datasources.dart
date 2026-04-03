import 'package:drift/drift.dart' as drift;
import 'package:movies_jam/config/database/database.dart';
import 'package:movies_jam/domain/datasources/local_storage_datasource.dart';
import 'package:movies_jam/domain/entities/movie.dart';

class DriftDataSources extends LocalStorageDataSource {
  final AppDatabase database;

  DriftDataSources([AppDatabase? databaseToUse])
    : database =
          databaseToUse ??
          db; // Usa la base de datos proporcionada o la instancia global

  //* -- Implementación de los métodos de LocalStorageDataSource usando Drift -- */
  @override
  Future<bool> isFavoriteMovie(int movieId) async {
    /* --------------------------- Construir el Query --------------------------- */

    final query = database.select(database.favoriteMovies)
      ..where((table) => table.movieId.equals(movieId));

    /* ---------------------------- Ejecutar el Query --------------------------- */

    final favoriteMovies = await query
        .getSingleOrNull(); // Ejecuta el query y obtiene un resultado

    /* --------------------- Retornar el resultado del Query -------------------- */
    return favoriteMovies !=
        null; // Retorna true si la película es favorita, false en
  }

  /* -------------------------------------------------------------------------- */

  //* -- Implementación del método loadFavoriteMovies para cargar las películas favoritas con paginación -- */
  @override
  Future<List<Movie>> loadFavoriteMovies({
    int limit = 10,
    int offset = 0,
  }) async {
    /* --------------------------- Construir el Query --------------------------- */

    final query = database.select(database.favoriteMovies)
      ..limit(limit, offset: offset);

    /* ---------------------------- Ejecutar el Query --------------------------- */

    final favoriteMovieRows = await query.get();
    final movies = favoriteMovieRows
        .map(
          (row) => Movie(
            adult:
                false, // Desde aqui,  No se almacena esta información en la base de datos, se asume que no es para adultos
            genreIds: const [],
            originalLanguage: '',
            overview: '',
            popularity: 0,
            releaseDate: DateTime.now(),
            video: false,
            voteCount:
                0, // hasta aqui, No se almacena esta información en la base de datos, se asume que no tiene votos
            id: row.movieId,
            backdropPath: row.backdropPath,
            originalTitle: row.originalTitle,
            posterPath: row.posterPath,
            title: row.title,
            voteAverage: row.voteAverage,
          ),
        )
        .toList(); // Mapea los resultados a una lista de objetos Movie

    /* --------------------- Retornar el resultado del Query -------------------- */

    return movies; // Retorna la lista de películas favoritas
  }

  /* -------------------------------------------------------------------------- */

  //* -- Implementación del método toggleFavoriteMovie para agregar o eliminar una película de favoritos -- */
  @override
  Future<void> toggleFavoriteMovie(Movie movie) async {
    /* --------------------------- Construir el Query --------------------------- */
    final isFavorite = await isFavoriteMovie(movie.id);
    // Si la película ya es favorita, eliminarla de la base de datos, si no, insertarla
    if (isFavorite) {
      final deleteQuery = database.delete(database.favoriteMovies)
        ..where((table) => table.movieId.equals(movie.id));
      await deleteQuery.go();
      return;
    }
    //  Si la película no es favorita, insertarla en la base de datos
    await database
        .into(database.favoriteMovies)
        .insert(
          FavoriteMoviesCompanion.insert(
            movieId: movie.id,
            backdropPath: movie.backdropPath,
            originalTitle: movie.originalTitle,
            posterPath: movie.posterPath,
            title: movie.title,
            voteAverage: drift.Value(movie.voteAverage),
          ),
        ); // Si no es favorita, insertarla en la base de datos
  }
}
