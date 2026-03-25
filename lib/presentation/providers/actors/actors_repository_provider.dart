import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movies_jam/infraestructure/repositories/actor_repository_impl.dart';

import '../../../infraestructure/datasources/actor_movidb_datasource.dart';

// Provider para el repositorio de actores, se llama a la implementacion del repositorio y se le inyecta la datasource, es inmutable
final actorsRepositoryProvider = Provider((ref) {
  return ActorRepositoryImpl(ActorMoviedbDatasource());
});
