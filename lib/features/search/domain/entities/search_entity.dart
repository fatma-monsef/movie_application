


import 'package:movie_app/features/home/domain/entities/movie.dart';

class SearchMovieResponseEntity {
  final int page;
  final List<Movie> results;
  final int totalPages;
  final int totalResults;

  const SearchMovieResponseEntity({
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });
}