import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/responsive/inject_responsive_info.dart';
import 'package:movie_app/core/themes/colors.dart';
import 'package:movie_app/core/utils/widgets/custom_text.dart';
import 'package:movie_app/features/home/domain/entities/movie.dart';
import 'package:movie_app/features/home/presentation/controller/top_rated/cubit/top_rated_cubit.dart';
import 'package:movie_app/features/movie_details/presentation/get_movie_details/cubit/get_movie_datails_cubit.dart';
import 'package:movie_app/features/movie_details/presentation/ui_screens/movie_details.dart';

class TopRated extends StatefulWidget {
  const TopRated({super.key});

  @override
  State<TopRated> createState() => _TopRatedState();
}

class _TopRatedState extends State<TopRated> {
  @override

  void initState() {
    super.initState();
    context.read<TopRatedCubit>().getTopRated();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TopRatedCubit, TopRatedState>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        if(state is TopRatedLoading)
        {
          return Center(
            child: CircularProgressIndicator(),
          );
        }
        if (state is TopRatedSucess) {
                 var data  = state.movies.results;
                return GridView.builder(
                       itemCount:data.length,
                       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                       crossAxisCount: 4,
                       mainAxisSpacing: 10.h,
                       crossAxisSpacing: 10.w,
                       childAspectRatio: .6),
                    itemBuilder: (context, index) {
                        return GestureDetector (
                        onTap: () {
                           Navigator.push(
                                         context,
                                          MaterialPageRoute(
                                          builder: (context) => BlocProvider(
                                          create: (context) => GetMovieDatailsCubit(),
                                            
                                             child: MovieDetails(movie: data[index]),
                             ),
                             ),
                             );
},
                          child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                   child: Image.network(
                                           'https://image.tmdb.org/t/p/w500${data[index].posterPath}',
                                            fit: BoxFit.fill,
                                    ),
                                  ),
                        );
      });
}
              if(state is TopRatedFailure)
              {
                
                 return Center(
              child: CustomText(title: state.message,color: AppColors.white,));
              }
              return Container();
      },
    );
  }
}
