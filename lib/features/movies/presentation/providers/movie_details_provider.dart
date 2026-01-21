import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/movie_model.dart';
import 'movies_provider.dart';

class MovieDetailsNotifier extends FamilyAsyncNotifier<MovieDetail, String> {
  @override
  Future<MovieDetail> build(String arg) async {
    return ref.watch(movieRepositoryProvider).getMovieDetails(arg);
  }
}

final movieDetailsProvider =
    AsyncNotifierProvider.family<MovieDetailsNotifier, MovieDetail, String>(() {
      return MovieDetailsNotifier();
    });
