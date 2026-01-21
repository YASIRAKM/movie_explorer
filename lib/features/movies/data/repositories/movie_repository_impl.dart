import 'package:dio/dio.dart';
import '../../domain/repositories/i_movie_repository.dart';
import '../models/movie_model.dart';

class MovieRepositoryImpl implements IMovieRepository {
  final Dio _dio;

  MovieRepositoryImpl(this._dio);

  @override
  Future<List<Movie>> searchMovies(String query, {int page = 1}) async {
    if (query.isEmpty) return [];

    try {
      final response = await _dio.get(
        '',
        queryParameters: {'s': query, 'page': page},
      );

      if (response.data['Response'] == 'True') {
        final List results = response.data['Search'];
        return results.map((json) => Movie.fromJson(json)).toList();
      }
      return [];
    } catch (e) {
      throw Exception('Failed to fetch movies: $e');
    }
  }

  @override
  Future<MovieDetail> getMovieDetails(String imdbID) async {
    try {
      final response = await _dio.get(
        '',
        queryParameters: {'i': imdbID, 'plot': 'full'},
      );

      if (response.data['Response'] == 'True') {
        return MovieDetail.fromJson(response.data);
      }
      throw Exception('Movie not found');
    } catch (e) {
      throw Exception('Failed to fetch movie details: $e');
    }
  }
}
