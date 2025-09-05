import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:movie_app/features/search/data/models/search_model.dart';
import 'package:movie_app/main.dart';

class SearchRemoteDataSource {
  final Dio dio = Dio();
  final currentContext = navigatorKey.currentContext;

  Future<SearchMovieResponse> searchMovie(String keyWord) async {
    String language = currentContext?.locale == Locale('ar') ? 'ar' : 'en';
    try {
      var response = await dio.get(
          'https://api.themoviedb.org/3/search/movie?include_adult=false&language=$language&page=1&query=$keyWord',
          options: Options(headers: {
            "Authorization":
                "Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJmZDhhNGNkMDA3ZTNjOGMzN2YxZDllYTZiY2VkZTI3MyIsIm5iZiI6MTc1NjI4NDc4OS43NDQsInN1YiI6IjY4YWVjNzc1Y2RmZTlhYjAzYzYyNGE0NyIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.4iUEX_7-qHiQ17m5lyoYvdsCGwQJRlXlPrlI8VPhPm8",
            "accept": "application/json"
          }));
      if (response.statusCode == 200) {
        return SearchMovieResponse.fromJson(response.data);
      }
      throw Exception('no data');
    } catch (e) {
      throw e;
    }
  }
}