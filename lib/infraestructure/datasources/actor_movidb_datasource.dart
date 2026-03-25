//* -------- Creado para tener las interacciones con la BD de actores -------- */

import 'package:dio/dio.dart';
import 'package:movies_jam/config/constants/environment.dart';
import 'package:movies_jam/domain/datasources/actors_datasource.dart';
import 'package:movies_jam/domain/entities/actor.dart';
import 'package:movies_jam/infraestructure/mappers/actor_mapper.dart';
import 'package:movies_jam/infraestructure/models/moviedb/credits_response.dart';

// ----------------------- Conectar con la API de TheMovieDB ------------------/
class ActorMoviedbDatasource extends ActorsDatasource {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.themoviedb.org/3',
      queryParameters: {
        'api_key': Environment.theMovieDbKey,
        'language': 'es-MX',
      },
    ),
  );

  /* ------------------- Obtener Actores por ID de pelicula ------------------- */
  @override
  Future<List<Actor>> getActorsByMovie(String movieId) async {
    final response = await dio.get('/movie/$movieId/credits');
    final castResponse = CreditsResponse.fromJson(response.data);
    List<Actor> actors = castResponse.cast
        .map((cast) => ActorMapper.castToEntity(cast))
        .toList();
    return actors;
  }
}
