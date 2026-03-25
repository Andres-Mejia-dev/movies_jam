import 'package:animate_do/animate_do.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:movies_jam/domain/entities/movie.dart';

// El widget MoviesSlideshow muestra una lista de películas en un carrusel deslizante
class MoviesSlideshow extends StatelessWidget {
  final List<Movie> movies;
  const MoviesSlideshow({super.key, required this.movies});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SizedBox(
      height: 200,
      width: double.infinity,
      // El Swiper es un widget que permite crear un carrusel de imágenes o contenido deslizable
      child: Swiper(
        viewportFraction:
            0.8, // El tamaño de cada slide es el 80% del ancho del carrusel
        scale: 0.8, // La escala de los slides restantes es del 80%
        autoplay:
            true, // El carrusel se desliza automáticamente cada cierto tiempo
        // La paginación se muestra en la parte inferior del carrusel, con puntos que indican la posición actual
        pagination: SwiperPagination(
          margin: const EdgeInsets.only(top: 0),
          alignment: Alignment.bottomCenter,
          builder: DotSwiperPaginationBuilder(
            activeColor: colors.primary,
            color: colors.secondary,
          ),
        ),
        itemCount: movies.length,
        itemBuilder: (context, index) => _Slide(
          movie: movies[index],
        ), // Cada slide muestra una película diferente
      ),
    );
  }
}

// El widget _Slide representa una sola película en el carrusel, mostrando su póster
class _Slide extends StatelessWidget {
  final Movie movie;
  const _Slide({required this.movie});

  @override
  Widget build(BuildContext context) {
    // La decoración de cada slide incluye la imagen del póster de la película, bordes redondeados y una sombra para dar profundidad
    final decoration = BoxDecoration(
      image: DecorationImage(
        image: NetworkImage(movie.posterPath),
        fit: BoxFit.cover,
      ),
      borderRadius: BorderRadius.circular(10),
      boxShadow: const [
        BoxShadow(
          color: Colors.black45,
          blurRadius: 10,
          offset: Offset(0, 10), // Sombra para dar profundidad a las tarjetas
        ),
      ],
    );

    // El Padding agrega un espacio inferior al slide para evitar que quede pegado al borde inferior del carrusel
    return Padding(
      padding: const EdgeInsets.only(bottom: 30),
      child: DecoratedBox(
        decoration: decoration,
        // El ClipRRect se utiliza para recortar la imagen del póster con bordes redondeados, y el FadeIn agrega una animación de desvanecimiento al cargar la imagen
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.network(
            movie.backdropPath,
            fit: BoxFit
                .cover, // La imagen de fondo se ajusta para cubrir todo el espacio del slide
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress != null) {
                return const DecoratedBox(
                  decoration: BoxDecoration(color: Colors.black12),
                );
              }
              return FadeIn(
                child: child,
              ); // La imagen se muestra con una animación de desvanecimiento cuando se carga completamente
            },
          ),
        ),
      ),
    );
  }
}
