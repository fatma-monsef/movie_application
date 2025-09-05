import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/responsive/inject_responsive_info.dart';
import 'package:movie_app/features/home/presentation/controller/now_played_cubit.dart/cubit/now_played_cubit.dart';
import 'package:movie_app/features/movie_details/presentation/get_movie_details/cubit/get_movie_datails_cubit.dart';
import 'package:movie_app/features/movie_details/presentation/ui_screens/movie_details.dart';

class NowPlaying extends StatelessWidget {
  const NowPlaying({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<NowPlayedCubit,NowPlayedState>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        if(state is NowPlayedLoading)
        {
          return Center(
            child: CircularProgressIndicator(),
          );
        }
        if (state is NowPlayedSucess) {
              var data  = state.movies.results;
               return GridView.builder(
                
                  itemCount:state.movies.results.length,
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
                                            
                                             child: MovieDetails(movie: data[index]),
                             ),
                             ),
                             );
},
                     child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                                        'https://image.tmdb.org/t/p/w500${state.movies.results[index].posterPath}',
                               fit: BoxFit.fill,
                               ),
                                ),
                   );
                });
}
            if(state is NowPlayedFailure)
            {
                 return Center(
              child: Text(state.message));
            }
            return Container();
      },
    );
  }
}
