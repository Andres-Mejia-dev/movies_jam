import 'package:movies_jam/domain/entities/actor.dart';

// Clase abstracta que define el contrato para el repositorio de actores.
abstract class ActorsRepository {
  Future<List<Actor>> getActorsByMovie(String movieId);
}
