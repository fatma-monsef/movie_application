
import 'package:movie_app/features/home/domain/entities/cast_model.dart';
import 'package:movie_app/features/home/domain/entities/review_model.dart';


class MovieDetailsModel {
  final int id;
  final String title;
  final String overview;
  final String? posterPath;
  final String? backdropPath;
  final String releaseDate;
  final int runtime;
  final double voteAverage;
  final int voteCount;
  final int budget;
  final int revenue;
  final String status;
  final String? tagline;
  final List<Genre> genres;
  final List<Cast>? cast;
  final List<Review> reviews;

  MovieDetailsModel({
    required this.id,
    required this.title,
    required this.overview,
    required this.posterPath,
    required this.backdropPath,
    required this.releaseDate,
    required this.runtime,
    required this.voteAverage,
    required this.voteCount,
    required this.budget,
    required this.revenue,
    required this.status,
    required this.tagline,
    required this.genres,
    this.cast,
    required this.reviews,
  });

  factory MovieDetailsModel.fromJson(Map<String, dynamic> json) {
    return MovieDetailsModel(
      id: json['id'],
      title: json['title'],
      overview: json['overview'] ?? '',
      posterPath: json['poster_path'],
      backdropPath: json['backdrop_path'],
      releaseDate: json['release_date'] ?? '',
      runtime: json['runtime'] ?? 0,
      voteAverage: (json['vote_average'] as num).toDouble(),
      voteCount: json['vote_count'] ?? 0,
      budget: json['budget'] ?? 0,
      revenue: json['revenue'] ?? 0,
      status: json['status'] ?? '',
      tagline: json['tagline'],
      genres: (json['genres'] as List)
          .map((g) => Genre.fromJson(g))
          .toList(),

      cast: json['credits'] != null
          ? (json['credits']['cast'] as List)
              .map((c) => Cast.fromJson(c))
              .toList()
          : null,

    reviews: (json['reviews']?['results'] as List<dynamic>? ?? [])
    .map((r) => Review.fromJson(r))
    .toList(),
         
    );
  }
}

class Genre {
  final int id;
  final String name;

  Genre({required this.id, required this.name});

  factory Genre.fromJson(Map<String, dynamic> json) {
    return Genre(
      id: json['id'],
      name: json['name'],
    );
  }
}
