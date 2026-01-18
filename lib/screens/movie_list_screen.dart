import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/providers/movie_provider.dart';
import '/widgets/movie_card.dart';

class MovieListScreen extends StatefulWidget {
  //главный экран - список фильмов
  const MovieListScreen({super.key});

  @override
  State<MovieListScreen> createState() => _MovieListScreenState();
}

class _MovieListScreenState extends State<MovieListScreen> {
  @override
  Widget build(BuildContext context) {
    final movies = context.watch<MoviesProvider>().movies;
    return Scaffold(
      appBar: AppBar(title: const Text('Популярные фильмы')),
      body: ListView.builder(
        itemCount: movies.length,
        itemBuilder: (_, index) {
          final movie = movies[index];
          return MovieCard(movie: movie);
        },
      ),
    );
  }
}
