import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:movies_jam/domain/entities/movie.dart';
import 'package:movies_jam/presentation/widgets/movies/movie_poster_link.dart';

//* ---------------------------- Widget de tipo Masonry para mostrar una lista de películas ---------------------------
// Este widget recibe una lista de películas y un callback para cargar la siguiente página de películas favoritas cuando
// se acerca al final de la lista, el widget utiliza un ScrollController para detectar cuando el scroll está
// cerca del final de la lista y cargar la siguiente página de películas favoritas,
// si no hay más páginas para cargar se muestra un mensaje indicando que no hay más películas favoritas,
// el widget utiliza un MasonryGridView para mostrar las películas en un formato de tipo Masonry,
class MoviesMasonry extends StatefulWidget {
  final List<Movie> movies;
  final Future<List<Movie>> Function()? loadNextPage;

  const MoviesMasonry({super.key, required this.movies, this.loadNextPage});

  @override
  State<MoviesMasonry> createState() => _MoviesMasonryState();
}

// Estado del widget de tipo Masonry, aquí es donde se maneja el estado de la carga de la siguiente página de películas favoritas,
class _MoviesMasonryState extends State<MoviesMasonry> {
  bool isLastPage = false;
  bool isLoading = false;

  final scrollController = ScrollController();

  // ---- Aquí se agrega un listener al ScrollController para detectar cuando el scroll está cerca del final de la lista y cargar la siguiente página de películas --//
  @override
  void initState() {
    super.initState();

    scrollController.addListener(() {
      // Si el scroll está cerca del final de la lista, se carga la siguiente página de películas
      if (scrollController.position.pixels + 200 >=
          scrollController.position.maxScrollExtent) {
        loadNextPageMovies();
      }
    });
  }

  // ---- Aquí se elimina el listener del ScrollController para evitar fugas de memoria --//
  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  // ---- Aquí se carga la siguiente página de películas favoritas --//
  void loadNextPageMovies() async {
    if (isLoading || isLastPage) return;
    if (widget.loadNextPage == null) return;

    isLoading = true;
    final movies = await widget.loadNextPage!();
    isLoading = false;

    if (movies.isEmpty) {
      isLastPage = true;
    }
  }

  //* ---- Aquí se construye el widget de tipo Masonry --//
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: MasonryGridView.count(
        controller: ScrollController(),
        crossAxisCount: 3,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        itemCount: widget.movies.length,
        itemBuilder: (context, index) {
          if (index == 1) {
            return Column(
              children: [
                const SizedBox(height: 30),
                MoviePosterLink(movie: widget.movies[index]),
              ],
            );
          }
          return MoviePosterLink(movie: widget.movies[index]);
        },
      ),
    );
  }
}
