import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movies_jam/domain/entities/movie.dart';

import 'movies_providers.dart';

/// Este provider se encarga de obtener las películas que se mostrarán en el slideshow, en este caso, las primeras 7 películas en cartelera
final moviesSlideshowProvider = Provider<List<Movie>>((ref) {
  final nowPlayingMovies = ref.watch(nowPlayingMoviesProvider);
  if (nowPlayingMovies.isEmpty) return [];
  return nowPlayingMovies.sublist(
    0,
    7,
  ); // Solo mostramos las primeras 6 películas
});
