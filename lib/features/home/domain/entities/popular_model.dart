import 'package:movie_app/features/home/domain/entities/movie.dart';

class PopularModel {
  final int page;
  final List<Movie> results;
  final int totalPages;
  final int totalResults;

  PopularModel({
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });

  factory PopularModel.fromJson(Map<String, dynamic> json) {
    return PopularModel(
      page: json['page'],
      results: (json['results'] as List)
          .map((e) => Movie.fromJson(e))
          .toList(),
      totalPages: json['total_pages'],
      totalResults: json['total_results'],
    );
  }

}