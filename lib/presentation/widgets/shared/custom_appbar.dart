import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:movies_jam/domain/entities/movie.dart';
import 'package:movies_jam/presentation/delegates/search_movie_delegate.dart';
import 'package:movies_jam/presentation/providers/providers.dart';

// Widget personalizado para el AppBar de la aplicación
class CustomAppBar extends ConsumerWidget {
  const CustomAppBar({super.key});

  // El método build es donde se define cómo se renderiza el widget
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final titleStyle = Theme.of(context).textTheme.titleMedium;

    /* ------- App Bar personalizada con icono, texto y botón de búsqueda ------- */
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: SizedBox(
          width: double.infinity, // Ocupa todo el ancho disponible
          child: Row(
            children: [
              Icon(
                Icons.movie_outlined,
                color: colors.primary,
              ), // Icono de película con el color primario del tema
              const SizedBox(
                width: 5,
              ), // Espacio entre el icono de movie jam y el texto
              Text('Movies JAM', style: titleStyle),

              const Spacer(), // Espacio flexible para empujar el botón de búsqueda a la derecha
              /* ----------------- Botón de búsqueda ------------------- */
              IconButton(
                onPressed: () {
                  // Se obtiene la lista de películas buscadas
                  final searchedMovies = ref.read(searchedMoviesProvider);

                  // Se obtiene la consulta de búsqueda actual
                  final searchQuery = ref.read(searchQueryProvider);

                  // Se muestra el cuadro de diálogo de búsqueda personalizado
                  // Se pasa como parámetro la función que se ejecutará cuando el usuario busque una película
                  showSearch<Movie?>(
                    query: searchQuery,
                    context: context,
                    delegate: SearchMovieDelegate(
                      initialMovies: searchedMovies,
                      searchMovies: ref
                          .read(searchedMoviesProvider.notifier)
                          .searchMoviesByQuery,
                    ),
                  ).then((movie) {
                    if (movie == null) return;
                    if (context.mounted) {
                      context.push(
                        '/home/0/movie/${movie.id}',
                      ); //? Navega a la pantalla de detalles de la película seleccionada
                    }
                  });
                },
                icon: const Icon(Icons.search),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
