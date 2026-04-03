import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:movies_jam/domain/entities/movie.dart';

/// Widget que muestra el poster de una película y al hacer clic navega a la página de detalles de la película.
class MoviePosterLink extends StatelessWidget {
  final Movie movie;
  const MoviePosterLink({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push('/home/0/movie/${movie.id}'),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Image.network(movie.posterPath),
      ),
    );
  }
}
