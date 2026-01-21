import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/movie_model.dart';
import '../../domain/repositories/i_movie_repository.dart';
import '../../data/repositories/movie_repository_impl.dart';
import '../../../../core/network/dio_client.dart';
import 'dart:async';

final dioClientProvider = Provider((ref) => DioClient());

final movieRepositoryProvider = Provider<IMovieRepository>((ref) {
  final dio = ref.watch(dioClientProvider).dio;
  return MovieRepositoryImpl(dio);
});

class MoviesState {
  final List<Movie> movies;
  final bool isLoadingMore;
  final int currentPage;
  final String currentQuery;
  final bool hasReachedMax;

  MoviesState({
    required this.movies,
    required this.isLoadingMore,
    required this.currentPage,
    required this.currentQuery,
    required this.hasReachedMax,
  });

  MoviesState copyWith({
    List<Movie>? movies,
    bool? isLoadingMore,
    int? currentPage,
    String? currentQuery,
    bool? hasReachedMax,
  }) {
    return MoviesState(
      movies: movies ?? this.movies,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      currentPage: currentPage ?? this.currentPage,
      currentQuery: currentQuery ?? this.currentQuery,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    );
  }
}

class MoviesNotifier extends AsyncNotifier<MoviesState> {
  Timer? _debounce;

  @override
  Future<MoviesState> build() async {
    final movies = await ref
        .read(movieRepositoryProvider)
        .searchMovies('Avengers');
    return MoviesState(
      movies: movies,
      isLoadingMore: false,
      currentPage: 1,
      currentQuery: 'Avengers',
      hasReachedMax: movies.length < 10,
    );
  }

  void onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () async {
      if (query.isEmpty) return;

      final currentState = state.value;
      state = const AsyncValue.loading();

      state = await AsyncValue.guard(() async {
        final movies = await ref
            .read(movieRepositoryProvider)
            .searchMovies(query);
        return (currentState ?? await build()).copyWith(
          movies: movies,
          currentQuery: query,
          currentPage: 1,
          hasReachedMax: movies.length < 10,
        );
      });
    });
  }

  Future<void> loadMore() async {
    final currentState = state.value;
    if (currentState == null ||
        currentState.isLoadingMore ||
        currentState.hasReachedMax)
      return;

    state = AsyncValue.data(currentState.copyWith(isLoadingMore: true));

    try {
      final nextPage = currentState.currentPage + 1;
      final newMovies = await ref
          .read(movieRepositoryProvider)
          .searchMovies(currentState.currentQuery, page: nextPage);

      state = AsyncValue.data(
        currentState.copyWith(
          movies: [...currentState.movies, ...newMovies],
          currentPage: nextPage,
          isLoadingMore: false,
          hasReachedMax: newMovies.length < 10,
        ),
      );
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

final moviesProvider = AsyncNotifierProvider<MoviesNotifier, MoviesState>(() {
  return MoviesNotifier();
});
