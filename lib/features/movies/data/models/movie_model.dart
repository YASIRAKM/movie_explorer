class Movie {
  final String title;
  final String year;
  final String imdbID;
  final String type;
  final String poster;

  Movie({
    required this.title,
    required this.year,
    required this.imdbID,
    required this.type,
    required this.poster,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      title: json['Title'] ?? '',
      year: json['Year'] ?? '',
      imdbID: json['imdbID'] ?? '',
      type: json['Type'] ?? '',
      poster: (json['Poster'] == null || json['Poster'] == 'N/A')
          ? 'https://via.placeholder.com/300x450?text=No+Poster'
          : json['Poster'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Title': title,
      'Year': year,
      'imdbID': imdbID,
      'Type': type,
      'Poster': poster,
    };
  }
}

class MovieDetail extends Movie {
  final String genre;
  final String director;
  final String plot;
  final String imdbRating;

  MovieDetail({
    required super.title,
    required super.year,
    required super.imdbID,
    required super.type,
    required super.poster,
    required this.genre,
    required this.director,
    required this.plot,
    required this.imdbRating,
  });

  factory MovieDetail.fromJson(Map<String, dynamic> json) {
    return MovieDetail(
      title: json['Title'] ?? '',
      year: json['Year'] ?? '',
      imdbID: json['imdbID'] ?? '',
      type: json['Type'] ?? '',
      poster: (json['Poster'] == null || json['Poster'] == 'N/A')
          ? 'https://via.placeholder.com/300x450?text=No+Poster'
          : json['Poster'],
      genre: json['Genre'] ?? '',
      director: json['Director'] ?? '',
      plot: json['Plot'] ?? '',
      imdbRating: json['imdbRating'] ?? '',
    );
  }
}
