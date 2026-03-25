//* --------- llamar a datasource y el datasource llama a los metodos -------- */

import 'package:movies_jam/domain/datasources/actors_datasource.dart';
import 'package:movies_jam/domain/entities/actor.dart';
import 'package:movies_jam/domain/repositories/actors_repository.dart';

// ----------- Implementacion del repository de actores, aqui se inyecta la dependencia del datasource ----------- /

class ActorRepositoryImpl extends ActorsRepository {
  final ActorsDatasource dataSource;

  ActorRepositoryImpl(this.dataSource);

  @override
  Future<List<Actor>> getActorsByMovie(String movieId) {
    return dataSource.getActorsByMovie(movieId);
  }
}
