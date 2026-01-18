import 'dart:convert';
import 'package:http/http.dart' as http;
import '/models/movie.dart';

class TmdbService {
  static const _apiKey = 'a7a92203df04ad2b7436368866e34d5f';
  static const _baseUrl = 'https://api.themoviedb.org/3';

  Future<List<Movie>> fetchMovies() async {
    final response = await http.get(
      Uri.parse('$_baseUrl/movie/popular?api_key=$_apiKey&language=ru-RU'),
    );
    final data = json.decode(response.body);
    return (data['results'] as List).map((e) => Movie.fromJson(e)).toList();
  }
}
