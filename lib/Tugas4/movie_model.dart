// File: lib/movie_model.dart

class Movie {
  final String title;
  final String overview;
  final String posterPath;

  Movie({
    required this.title,
    required this.overview,
    required this.posterPath,
  });

  // Base URL poster TMDB
  static const String imageBaseUrl = "https://image.tmdb.org/t/p/w500";

  // Factory untuk parsing 1 item movie
  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      title: json['title'] ?? '',
      overview: json['overview'] ?? '',
      posterPath: json['poster_path'] ?? '',
    );
  }

  // Getter untuk gambar lengkap
  String get fullPosterPath => "$imageBaseUrl$posterPath";
}
