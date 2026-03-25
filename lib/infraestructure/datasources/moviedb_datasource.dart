// Creado para tener las interacciones con la BD de movidb

import 'package:dio/dio.dart';
import 'package:movies_jam/config/constants/environment.dart';
import 'package:movies_jam/domain/datasources/movies_datasource.dart';

import 'package:movies_jam/domain/entities/movie.dart';
import 'package:movies_jam/infraestructure/mappers/movie_mapper.dart';
import 'package:movies_jam/infraestructure/models/moviedb/moviedb_response.dart';

import '../models/moviedb/movie_details.dart';

// ----------------------- Conectar con la API de TheMovieDB ----------------------- */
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

  /* ----------------------- Convertir Json a Movies ----------------------- */
  List<Movie> _jsonToMovies(Map<String, dynamic> json) {
    final movieDBResponse = MovieDbResponse.fromJson(json);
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

  // ----------------------- Peliculas en cartelera ----------------------- */
  @override
  Future<List<Movie>> getNowPlaying({int page = 1}) async {
    final response = await dio.get(
      '/movie/now_playing',
      queryParameters: {
        'page': page,
      }, // Pasar el número de página como parámetro en la consulta para obtener la página correcta de resultados
    );

    return _jsonToMovies(response.data);
  }

  // ----------------------- Peliculas populares ----------------------- */
  @override
  Future<List<Movie>> getPopular({int page = 1}) async {
    final response = await dio.get(
      '/movie/popular',
      queryParameters: {
        'page': page,
      }, // Pasar el número de página como parámetro en la consulta para obtener la página correcta de resultados
    );

    return _jsonToMovies(response.data);
  }

  // ----------------------- Peliculas mejor valoradas ----------------------- */
  @override
  Future<List<Movie>> getTopRated({int page = 1}) async {
    final response = await dio.get(
      '/movie/top_rated',
      queryParameters: {
        'page': page,
      }, // Pasar el número de página como parámetro en la consulta para obtener la página correcta de resultados
    );

    return _jsonToMovies(response.data);
  }

  // ----------------------- Próximas películas ----------------------- */
  @override
  Future<List<Movie>> getUpcoming({int page = 1}) async {
    final response = await dio.get(
      '/movie/upcoming',
      queryParameters: {
        'page': page,
      }, // Pasar el número de página como parámetro en la consulta para obtener la página correcta de resultados
    );

    return _jsonToMovies(response.data);
  }

  // ----------------------- Buscar películas  ----------------------- */
  @override
  Future<Movie> getMovieById(String id) async {
    final response = await dio.get('/movie/$id');
    if (response.statusCode != 200) {
      throw Exception('Error al obtener la película $id');
    }
    final movieDetails = MovieDetails.fromJson(response.data);
    final Movie movie = MovieMapper.movieDetailsToEntity(movieDetails);
    return movie;
  }

  // ----------------------- Buscar películas por texto ----------------------- */
  @override
  Future<List<Movie>> searchMovies(String query) async {
    if (query.isEmpty) return [];
    final response = await dio.get(
      '/search/movie',
      queryParameters: {'query': query},
    );

    return _jsonToMovies(response.data);
  }
}
