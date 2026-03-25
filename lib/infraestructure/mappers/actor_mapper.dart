//* Conversión de como luce un objeto hacia nuestro tipo de objeto personalizado

import 'package:movies_jam/domain/entities/actor.dart';
import 'package:movies_jam/infraestructure/models/moviedb/credits_response.dart';

// Esta clase no necesita ser instanciada, por eso el constructor es estatico
// Se usa para mapear un objeto Cast (de la API) hacia un objeto Actor (nuestro)
class ActorMapper {
  static Actor castToEntity(Cast cast) => Actor(
    id: cast.id,
    name: cast.name,
    character: cast.character,
    profilePath: cast.profilePath != null
        ? 'https://image.tmdb.org/t/p/w500${cast.profilePath}'
        : 'https://st3.depositphotos.com/4111759/13425/v/600/depositphotos_134255710-stock-illustration-avatar-vector-male-profile-gray.jpg',
  );
}
