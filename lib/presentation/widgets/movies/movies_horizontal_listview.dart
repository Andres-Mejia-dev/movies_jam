//* ---------------------------- Widget Horizontal ---------------------------

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:movies_jam/config/helpers/human_formats.dart';
import 'package:movies_jam/domain/entities/movie.dart';

import 'package:animate_do/animate_do.dart';

// Widget personalizado para mostrar una lista horizontal de películas, con un título y un subtítulo opcional
class MoviesHorizontalListview extends StatefulWidget {
  final List<Movie> movies;
  final String? title;
  final String? subtitle;
  final VoidCallback?
  loadNextPage; // Callback para cargar la siguiente página de películas

  const MoviesHorizontalListview({
    super.key,
    required this.movies,
    this.title,
    this.subtitle,
    this.loadNextPage,
  });

  @override
  State<MoviesHorizontalListview> createState() =>
      _MoviesHorizontalListviewState();
}

/* -------------------------------------------------------------------------- */

// Estado del widget personalizado para mostrar una lista horizontal de películas, aquí es donde se maneja el controlador de desplazamiento para detectar cuando se acerca al final de la lista y cargar más películas
class _MoviesHorizontalListviewState extends State<MoviesHorizontalListview> {
  final scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // Agregamos un listener al controlador de desplazamiento para detectar cuando se acerca al final de la lista y cargar más películas
    scrollController.addListener(() {
      if (widget.loadNextPage == null) return;
      if ((scrollController.position.pixels + 200) >=
          scrollController.position.maxScrollExtent) {
        widget.loadNextPage!();
      }
    });
  }

  @override
  void dispose() {
    scrollController
        .dispose(); // Libera los recursos del controlador de desplazamiento cuando el widget se destruye
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 350,
      child: Column(
        children: [
          if (widget.title != null || widget.subtitle != null)
            _Title(
              title: widget.title,
              subtitle: widget.subtitle,
            ), // Título y subtítulo de la sección
          // Lista horizontal de películas
          Expanded(
            child: ListView.builder(
              controller:
                  scrollController, // Controlador para detectar el desplazamiento y cargar más películas cuando se acerca al final de la lista
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(), // Tipo de desplazamiento
              itemCount: widget.movies.length,
              itemBuilder: (context, index) {
                return FadeInRight(
                  child: _Slide(movie: widget.movies[index]),
                ); // Widget para mostrar cada película
              },
            ),
          ),
        ],
      ),
    );
  }
}

/* -------------------------------------------------------------------------- */

/// Widget privado para mostrar cada película en la lista horizontal, con su imagen y título
class _Slide extends StatelessWidget {
  final Movie movie;
  const _Slide({required this.movie});

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // El widget SizedBox se utiliza para establecer un tamaño fijo para la imagen del póster de la película, y el ClipRRect se utiliza para recortar la imagen con bordes redondeados
          SizedBox(
            width: 150,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                movie.posterPath,
                fit: BoxFit
                    .cover, // Ajusta la imagen para cubrir completamente el área del widget, manteniendo su proporción igual todas las imagenes
                width: 150,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress != null) {
                    return const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Center(
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    );
                  }
                  return GestureDetector(
                    onTap: () => context.push('/home/0/movie/${movie.id}'),

                    child: FadeIn(child: child),
                  );
                  // La imagen se muestra con una animación de desvanecimiento cuando se carga completamente
                },
              ),
            ),
          ), // Imagen del póster de la película con bordes redondeados
          const SizedBox(
            height: 7,
          ), // Espacio vertical entre la imagen y el título de la película
          //* Título de la película
          SizedBox(
            width: 150,
            child: Text(
              movie.title,
              maxLines: 2,
              style: textStyle.titleSmall,
              overflow: TextOverflow.ellipsis,
            ), // Título de la película, con un máximo de 2 líneas y puntos suspensivos si el texto es demasiado largo
          ),

          //* ----------------------- Calificación de la película ---------------------- */
          Row(
            children: [
              const Icon(
                Icons.star_half_outlined,
                color: Colors.amber,
                size: 15,
              ), // Icono de estrella para representar la calificación de la película
              const SizedBox(
                width: 5,
              ), // Espacio horizontal entre el icono y el texto
              Text(
                movie.voteAverage.toStringAsFixed(
                  1,
                ), // Calificación de la película formateada con un decimal, utilizando el estilo de texto bodyMedium y un color amarillo para resaltar la calificación
                style: textStyle.bodyMedium?.copyWith(color: Colors.amber),
              ),
              const SizedBox(width: 10),
              Text(
                HumanFormats.number(movie.popularity, 1),
                style: textStyle.bodySmall,
              ), // Popularidad de la película formateada utilizando la clase HumanFormats para mostrarla de manera legible
            ],
          ),
        ],
      ),
    );
  }
}

/* -------------------------------------------------------------------------- */
// Widget privado para mostrar el título y subtítulo de la sección, si se proporcionan
class _Title extends StatelessWidget {
  final String? title;
  final String? subtitle;
  const _Title({this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    final titleStyle = Theme.of(context).textTheme.titleMedium;

    return Container(
      padding: const EdgeInsets.only(
        top: 10,
        bottom: 10,
      ), // Espacio vertical entre el título de la sección y las películas
      margin: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          if (title != null) Text(title!, style: titleStyle),

          const Spacer(), // Espaciador para separar el título del botón de subtítulo

          if (subtitle != null)
            FilledButton.tonal(
              style: const ButtonStyle(visualDensity: VisualDensity.compact),
              onPressed: () {},
              child: Text(subtitle!),
            ), // Botón para mostrar el subtítulo, si se proporciona
        ],
      ),
    );
  }
}
