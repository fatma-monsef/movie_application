import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';
import 'package:movie_app/features/home/domain/entities/slider_imager_model.dart';

part 'slider_controller_state.dart';

class SliderControllerCubit extends Cubit<SliderControllerState> {
  SliderControllerCubit() : super(SliderControllerInitial());
  Future<void>getSliderImage()async{
     emit(SliderControllerLoading());
     Dio dio=Dio();
     try{
      var res= await dio.get("https://api.themoviedb.org/3/movie/top_rated?language=en-US&page=1",
       options: Options(headers:{
                               "Authorization":"Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJmZDhhNGNkMDA3ZTNjOGMzN2YxZDllYTZiY2VkZTI3MyIsIm5iZiI6MTc1NjI4NDc4OS43NDQsInN1YiI6IjY4YWVjNzc1Y2RmZTlhYjAzYzYyNGE0NyIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.4iUEX_7-qHiQ17m5lyoYvdsCGwQJRlXlPrlI8VPhPm8",
                               "accept":"application/json"
       }));

       if (res.statusCode==200)
       {
         var images= SliderImagesModel.fromJson(res.data).imageUrls;
         emit(SliderControllerSucess(images));
       }
     }
     catch(e)
     {
         emit(SliderControllerFailure(e.toString()));
         throw e;
     }
  }

}
