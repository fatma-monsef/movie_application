import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';
import 'package:movie_app/features/home/domain/entities/upcoming_model.dart';

part 'upcoming_state.dart';

class UpcomingCubit extends Cubit<UpcomingState> {
  UpcomingCubit() : super(UpcomingInitial());
  Future<void>getUpComing ()async{
   emit(UpcomingLoading());
   Dio dio=Dio();
   try {
  var res= await dio.get("https://api.themoviedb.org/3/movie/upcoming?language=en-US&page=1",
   options: Options(headers: {'accept': 'application/json',
      "Authorization":"Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJmZDhhNGNkMDA3ZTNjOGMzN2YxZDllYTZiY2VkZTI3MyIsIm5iZiI6MTc1NjI4NDc4OS43NDQsInN1YiI6IjY4YWVjNzc1Y2RmZTlhYjAzYzYyNGE0NyIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.4iUEX_7-qHiQ17m5lyoYvdsCGwQJRlXlPrlI8VPhPm8"}));
  
  if(res.statusCode==200)
  {
    emit(UpcomingSucess(UpcomingMoviesModel.fromJson(res.data)));
  }
}  catch (e) {
      emit(UpcomingFailure(e.toString()));
}
  }

}
