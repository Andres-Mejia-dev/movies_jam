import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movies_jam/infraestructure/datasources/moviedb_datasource.dart';
import 'package:movies_jam/infraestructure/repositories/movie_repository_impl.dart';

// Provider para el repositorio de peliculas, se llama a la implementacion del repositorio y se le inyecta la datasource, es inmutable
final movieRepositoryProvider = Provider((ref) {
  return MovieRepositoryImpl(MoviedbDatasource());
});
