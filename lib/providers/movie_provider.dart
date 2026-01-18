import 'package:flutter/material.dart';
import '/models/movie.dart';
import '/services/tmdb_service.dart';

class MoviesProvider extends ChangeNotifier {
  final _service = TmdbService();
  List<Movie> _movies = [];
  List<Movie> get movies => _movies;

  Future<void> loadMovies() async {
    _movies = await _service.fetchMovies();
    notifyListeners();
  }

  void addMovie(Movie movie) {
    _movies.add(movie);
    notifyListeners();
  }
}
