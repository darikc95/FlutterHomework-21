class Movie {
  final int id;
  final String title;
  final String overview;
  final String posterUrl;
  final String releaseDate;
  final double rating;

  Movie({
    required this.id,
    required this.title,
    required this.overview,
    required this.posterUrl,
    required this.releaseDate,
    required this.rating,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'],
      title: json['title'],
      overview: json['overview'],
      posterUrl: 'https://image.tmdb.org/t/p/w500${json['poster_path']}',
      releaseDate: json['release_date'] ?? '',
      rating: (json['vote_average'] as num).toDouble(),
    );
  }
}
