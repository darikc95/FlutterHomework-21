import 'package:flutter/material.dart';
import '/models/movie.dart';

class MovieDetailScreen extends StatefulWidget {
  //детали фильма
  final Movie movie;
  const MovieDetailScreen({super.key, required this.movie});

  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.movie.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Image.network(widget.movie.posterUrl),
            const SizedBox(height: 16),
            Text(widget.movie.overview),
            const SizedBox(height: 8),
            Text('Дата выхода: ${widget.movie.releaseDate}'),
          ],
        ),
      ),
    );
  }
}
