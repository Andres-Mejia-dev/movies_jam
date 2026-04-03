import 'dart:async';

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:movies_jam/config/helpers/human_formats.dart';
import 'package:movies_jam/domain/entities/movie.dart';

// Callback que se encarga de buscar las películas
typedef SearchMoviesCallback = Future<List<Movie>> Function(String query);

/* ------------- Delegate que se encarga de la barra de búsqueda ------------ */
class SearchMovieDelegate extends SearchDelegate<Movie?> {
  final SearchMoviesCallback searchMovies;
  List<Movie> initialMovies;

  // Stream que se encarga de emitir las películas buscadas
  StreamController<List<Movie>> debouncedMovies = StreamController.broadcast();

  // Stream que se encarga de emitir el estado de carga de las películas
  StreamController<bool> isLoadingStream = StreamController.broadcast();
  Timer? _debounceTimer;

  SearchMovieDelegate({
    required this.searchMovies,
    required this.initialMovies,
  });

  void clearStreams() {
    debouncedMovies.close();
    _debounceTimer?.cancel();
  }

  // Función que se ejecuta cuando el usuario escribe en la barra de búsqueda
  void _onQueryChanged(String query) {
    isLoadingStream.add(true); // Se muestra el indicador de carga
    if (_debounceTimer?.isActive ?? false) _debounceTimer!.cancel();

    _debounceTimer = Timer(const Duration(milliseconds: 500), () async {
      if (query.isEmpty) {
        debouncedMovies.add([]);
        return;
      }
      final movies = await searchMovies(query);
      initialMovies =
          movies; // siempre va tener las últimas películas que tenemos
      debouncedMovies.add(movies);
      // Se detiene el indicador de carga cuando se suben las peliculas
      isLoadingStream.add(false);
    });
  }

  // Widget que se muestra cuando el usuario escribe en la barra de búsqueda
  Widget buildResultsAndSuggestions() {
    /* ----- StreamBuilder que se encarga de construir la lista de películas ---- */
    return StreamBuilder(
      initialData: initialMovies,
      stream: debouncedMovies.stream,
      builder: (context, snapshot) {
        final movies = snapshot.data ?? [];

        return ListView.builder(
          itemCount: movies.length,
          itemBuilder: (context, index) => _MovieItem(
            movie: movies[index],
            onMovieSelected: (context, movie) {
              clearStreams();
              close(context, movie);
            },
          ),
        );
      },
    );
  }

  @override
  String get searchFieldLabel => 'Buscar Película';

  @override
  TextStyle get searchFieldStyle => TextStyle(
    color: query.isEmpty ? Colors.grey.withValues(alpha: 0.8) : Colors.black87,
    fontSize: 18,
  );

  /* ---------------------- Icono de la barra de búsqueda --------------------- */
  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      // Botón de refrescar o limpiar
      StreamBuilder(
        initialData: false,
        stream: isLoadingStream.stream,
        builder: (context, snapshot) {
          if (snapshot.data ?? false) {
            /* --------------------------- Botón de refrescar --------------------------- */
            return SpinPerfect(
              duration: const Duration(seconds: 20),
              spins: 10,
              infinite: true,

              child: IconButton(
                onPressed: () => query = '',
                icon: const Icon(Icons.refresh_rounded),
              ),
            );
          }
          /* ---------------------------- Botón de limpiar ---------------------------- */
          return FadeIn(
            animate: query.isNotEmpty,

            child: IconButton(
              onPressed: () => query = '',
              icon: const Icon(Icons.clear_rounded),
            ),
          );
        },
      ),
    ];
  }

  // Icono que cierra la barra de búsqueda
  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () => {clearStreams(), close(context, null)},
      icon: Icon(Icons.arrow_back_ios_new_rounded),
    );
  }

  // Widget que se muestra cuando el usuario presiona enter
  @override
  Widget buildResults(BuildContext context) {
    return buildResultsAndSuggestions();
  }

  // Widget que se muestra cuando el usuario escribe en la barra de búsqueda
  @override
  Widget buildSuggestions(BuildContext context) {
    _onQueryChanged(query);
    return buildResultsAndSuggestions();
  }
}

/* -------------------------- Item de la lista de sugerencias ------------------------- */
class _MovieItem extends StatelessWidget {
  final Movie movie;
  final Function onMovieSelected;
  const _MovieItem({required this.movie, required this.onMovieSelected});

  @override
  Widget build(BuildContext context) {
    final textStyles = Theme.of(context).textTheme;
    final size = MediaQuery.of(context).size;

    return GestureDetector(
      onTap: () {
        onMovieSelected(context, movie);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Row(
          children: [
            /* ---------------------------------- Image --------------------------------- */
            SizedBox(
              width: size.width * 0.2,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  movie.posterPath,
                  loadingBuilder: (context, child, loadingProgress) =>
                      FadeIn(child: child),
                ),
              ),
            ),
            const SizedBox(width: 10),

            /* ------------------------------- Descripción ------------------------------ */
            SizedBox(
              width: size.width * 0.7,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(movie.title, style: textStyles.titleMedium),
                  (movie.overview.length > 100)
                      ? Text('${movie.overview.substring(0, 100)}...')
                      : Text(movie.overview),

                  Row(
                    children: [
                      Icon(
                        Icons.star_half_rounded,
                        color: Colors.amber.shade800,
                        size: 10,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        HumanFormats.number(movie.voteAverage, 1),
                        style: textStyles.bodyMedium!.copyWith(
                          color: Colors.amber.shade800,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
