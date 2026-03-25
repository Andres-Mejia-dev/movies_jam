//* ------------------------------- Cache local ------------------------------ */

import 'package:flutter_riverpod/legacy.dart';
import 'package:movies_jam/domain/entities/actor.dart';
import 'package:movies_jam/presentation/providers/actors/actors_repository_provider.dart';

/* ------- Proveedor que se encarga de cargar los actores por pelicula ------ */

final actorsByMovieProvider =
    StateNotifierProvider<ActorsByMovieNotifier, Map<String, List<Actor>>>((
      ref,
    ) {
      // Obtengo la implementacion del repositorio
      final actorsRepository = ref.watch(actorsRepositoryProvider);
      return ActorsByMovieNotifier(
        getActors: actorsRepository.getActorsByMovie,
      );
    });

// Callback que se encarga de obtener los actores por pelicula *
typedef GetActorsCallback = Future<List<Actor>> Function(String movieId);

// Notificador que se encarga de manejar el estado de los actores por pelicula
class ActorsByMovieNotifier extends StateNotifier<Map<String, List<Actor>>> {
  final GetActorsCallback getActors;

  ActorsByMovieNotifier({required this.getActors}) : super({});

  // Metodo que se encarga de cargar los actores por pelicula
  Future<void> loadActors(String movieId) async {
    if (state[movieId] != null) return;
    final List<Actor> actors = await getActors(movieId);
    state = {...state, movieId: actors};
  }
}
