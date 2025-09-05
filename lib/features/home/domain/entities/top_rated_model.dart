import 'package:meta/meta.dart';
import 'package:movie_app/features/home/domain/entities/movie.dart';

class topRatedModel {
  final int page;
  final List<Movie> results;
  final int totalPages;
  final int totalResults;

  topRatedModel({
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });

  factory topRatedModel.fromJson(Map<String, dynamic> json) {
    return topRatedModel(
      page: json['page'],
      results: List<Movie>.from(json['results'].map((x) => Movie.fromJson(x))),
      totalPages: json['total_pages'],
      totalResults: json['total_results'],
    );
  }

}
