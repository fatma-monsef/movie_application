import 'package:movie_app/features/search/data/models/search_model.dart';

abstract class BaseSearchRepository {
  Future<SearchMovieResponse> searchMovie(String keyWord);
}