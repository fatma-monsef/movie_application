import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/responsive/inject_responsive_info.dart';
import 'package:movie_app/core/themes/colors.dart';
import 'package:movie_app/core/utils/widgets/custom_text.dart';
import 'package:movie_app/features/home/presentation/controller/popular_cubit/cubit/popular_cubit.dart';
import 'package:movie_app/features/movie_details/presentation/get_movie_details/cubit/get_movie_datails_cubit.dart';
import 'package:movie_app/features/movie_details/presentation/ui_screens/movie_details.dart';

class Popular extends StatefulWidget {
  const Popular({super.key});

  @override
  State<Popular> createState() => _PopularState();
}

class _PopularState extends State<Popular> {
  @override
  void initState() {
    super.initState();
    context.read<PopularCubit>().getPopular();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PopularCubit, PopularState>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        if(state is PopularLoading)
        {
           return Center(
            child:CircularProgressIndicator(),
           );
        }
        if (state is PopularSucess) {
          var data  = state.movies.results;
            return GridView.builder(
                 itemCount: data.length,
                 gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                 crossAxisCount: 4,
                 mainAxisSpacing: 10.h,
                 crossAxisSpacing: 10.w,
                 childAspectRatio: .6),
             itemBuilder: (context, index) {
                   return GestureDetector(
                    
                       onTap: () {
                           Navigator.push(
                                         context,
                                          MaterialPageRoute(
                                          builder: (context) => BlocProvider(
                                          create: (context) => GetMovieDatailsCubit(),
                                            
                                             child: MovieDetails(movie: data[index],),
                             ),
                             ),
                             );
},
                     child: ClipRRect(
                         borderRadius: BorderRadiusGeometry.circular(12),
                          child: Image.network(
                                "https://image.tmdb.org/t/p/w500${data[index].posterPath}",
                               
                                  fit: BoxFit.fill,
                               ),
                             ),
                   );
      });
}
     if(state is PopularFailure)
     {
          return Center(
              child: CustomText(title: state.message,color: AppColors.white,));
     }
     return Container();
      },
    );
  }
}
