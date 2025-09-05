import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/responsive/inject_responsive_info.dart';
import 'package:movie_app/core/themes/colors.dart';
import 'package:movie_app/core/utils/widgets/custom_text.dart';
import 'package:movie_app/features/home/presentation/controller/upcomnig_cubit/cubit/upcoming_cubit.dart';
import 'package:movie_app/features/movie_details/presentation/get_movie_details/cubit/get_movie_datails_cubit.dart';
import 'package:movie_app/features/movie_details/presentation/ui_screens/movie_details.dart';

class UpComing extends StatefulWidget {
  const UpComing({super.key});

  @override
  State<UpComing> createState() => _UpComingState();
}

class _UpComingState extends State<UpComing> {
  @override
  void initState() {
    super.initState();
   context.read<UpcomingCubit>().getUpComing();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UpcomingCubit, UpcomingState>(
      listener: (context, state) {
        // TODO: implement listener
      },
     
      builder: (context, state) {
        if(state is UpcomingLoading)
        {
          return Center(
            child: CircularProgressIndicator(),
          );
        }
        if (state is UpcomingSucess) {
          var data=state.movies.results;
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
                                            
                                             child: MovieDetails(movie: data[index], ),
                             ),
                             ),
                             );
},
               child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(12),
                     child: Image.network(
                       'https://image.tmdb.org/t/p/w500${data[index].posterPath}',
                         fit: BoxFit.fill,
                         ),
                       ),
             );
      });
}
       if(state is UpcomingFailure)
       {
           return Center(
              child: CustomText(title: state.message,color: AppColors.white,));
       }
       return Container();
      },
    );
  }
}
