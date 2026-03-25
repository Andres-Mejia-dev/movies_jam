import 'package:movies_jam/domain/entities/actor.dart';

// -------------- Clase que representa un datasource de actores ------------- */
abstract class ActorsDatasource {
  Future<List<Actor>> getActorsByMovie(String movieId);
}
