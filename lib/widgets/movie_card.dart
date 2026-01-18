import 'package:flutter/material.dart';
import '/models/movie.dart';
import '/screens/movie_detail_screen.dart';

class MovieCard extends StatelessWidget {
  final Movie movie;
  const MovieCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Image.network(movie.posterUrl, width: 50),
        title: Text(movie.title),
        subtitle: Text('⭐ ${movie.rating}'),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => MovieDetailScreen(movie: movie)),
          );
        },
      ),
    );
  }
}
