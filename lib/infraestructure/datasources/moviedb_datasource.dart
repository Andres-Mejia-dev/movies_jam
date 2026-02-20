// Creado para tener las interacciones con la BD de movidb

import 'package:dio/dio.dart';
import 'package:movies_jam/config/constants/environment.dart';
import 'package:movies_jam/domain/datasources/movies_datasource.dart';

import 'package:movies_jam/domain/entities/movie.dart';
import 'package:movies_jam/infraestructure/mappers/movie_mapper.dart';
import 'package:movies_jam/infraestructure/models/moviedb/moviedb_response.dart';

// Implementar MoviedbDatasource
class MoviedbDatasource extends MoviesDatasource {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.themoviedb.org/3',
      queryParameters: {
        'api_key': Environment.theMovieDbKey,
        'language': 'es-MX',
      },
    ),
  );

  @override
  Future<List<Movie>> getNowPlaying({int page = 1}) async {
    final response = await dio.get('/movie/now_playing');

    final movieDBResponse = MovieDbResponse.fromJson(
      response.data,
    ); // Convertir el json en un objeto

    final List<Movie> movies = movieDBResponse.results
        .where(
          (moviedb) => moviedb.posterPath != 'no-poster',
        ) // filtro para que no se muestre la imagen de no poster
        .map(
          (moviedb) => MovieMapper.movieDBToEntity(moviedb),
        ) // Convertir la lista de objetos en una lista de entidades
        .toList(); // convertir la lista de entidades en una lista
    return movies;
  }
}
