import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:meta/meta.dart';
import 'package:movie_app/features/movie_details/domain/entitie/movie_film.dart';
import 'package:movie_app/features/movie_details/presentation/ui_screens/movie_details.dart';
part 'get_movie_datails_state.dart';

class GetMovieDatailsCubit extends Cubit<GetMovieDatailsState> {
  GetMovieDatailsCubit() : super(GetMovieDatailsInitial());
  Future<void>getMovieDatails(int movieId)async{
    emit(GetMovieDatailsLoading());
    Dio dio=Dio();
    try {
  var res= await dio.get( "https://api.themoviedb.org/3/movie/${movieId}",
   queryParameters: {'language':'en-US'},
    options: Options(headers: { 'accept': 'application/json',
     "Authorization":"Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJmZDhhNGNkMDA3ZTNjOGMzN2YxZDllYTZiY2VkZTI3MyIsIm5iZiI6MTc1NjI4NDc4OS43NDQsInN1YiI6IjY4YWVjNzc1Y2RmZTlhYjAzYzYyNGE0NyIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.4iUEX_7-qHiQ17m5lyoYvdsCGwQJRlXlPrlI8VPhPm8"}));
  
     if(res.statusCode==200)
     {
      emit(GetMovieDatailsISucess(MovieDetailsModel.fromJson(res.data)));
  
     }
}  catch (e) {
    emit(GetMovieDatailsFailure(e.toString()));
}
       
  }

  
}
