import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movies_jam/presentation/providers/movies/movies_providers.dart';

// Pantalla principal de la app
class HomeScreen extends StatelessWidget {
  // Esta el nombre de la ruta para poder navegar a esta pantalla
  static const name = 'home-screen';

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Usamos el Environment para obtener la key de la api
    return const Scaffold(body: _HomeView());
  }
}

// Vista interna de la pantalla principal, esta es la que se encarga de mostrar los datos
class _HomeView extends ConsumerStatefulWidget {
  const _HomeView();

  @override
  _HomeViewState createState() => _HomeViewState();
}

class _HomeViewState extends ConsumerState<_HomeView> {
  @override
  void initState() {
    super.initState();
    // Cargamos la primera página de películas al iniciar la pantalla
    ref.read(nowPlayingMoviesProvider.notifier).loadNextPage();
  }

  @override
  Widget build(BuildContext context) {
    final nowPlayingMovies = ref.watch(
      nowPlayingMoviesProvider,
    ); // Obtenemos la lista de películas en cartelera desde el provider
    return ListView.builder(
      itemCount: nowPlayingMovies.length,
      itemBuilder: (context, index) {
        final movie = nowPlayingMovies[index];
        return ListTile(title: Text(movie.title));
      },
    );
  }
}
