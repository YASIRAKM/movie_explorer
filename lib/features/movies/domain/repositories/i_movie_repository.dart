import '../../data/models/movie_model.dart';

abstract class IMovieRepository {
  Future<List<Movie>> searchMovies(String query, {int page = 1});
  Future<MovieDetail> getMovieDetails(String imdbID);
}
