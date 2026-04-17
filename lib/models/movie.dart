class Movie {
  final String title;
  final String year;
  final String poster;
  final String imdbID;
  final String overview;

  Movie({
    required this.title,
    required this.year,
    required this.poster,
    required this.imdbID,
    required this.overview,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      title: json['Title'] ?? '',
      year: json['Year'] ?? '',
      poster: json['Poster'] ?? '',
      imdbID: json['imdbID'] ?? '',
      overview: json['Plot'] ?? '',
    );
  }
}
