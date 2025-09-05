import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/responsive/inject_responsive_info.dart';
import 'package:movie_app/core/themes/colors.dart';
import 'package:movie_app/core/utils/widgets/custom_text.dart';
import 'package:movie_app/features/home/domain/entities/movie.dart';
import 'package:movie_app/features/movie_details/presentation/compontent/about_movie.dart';
import 'package:movie_app/features/movie_details/presentation/compontent/cast.dart';
import 'package:movie_app/features/movie_details/presentation/compontent/reviews.dart';
import 'package:movie_app/features/movie_details/presentation/get_movie_details/cubit/get_movie_datails_cubit.dart';

class MovieDetails extends StatefulWidget {
  final Movie movie;
  // ignore: non_constant_identifier_names
  const MovieDetails({required this.movie, super.key});

  @override
  State<MovieDetails> createState() => _MovieDetailsState();
}

class _MovieDetailsState extends State<MovieDetails> {
  @override
  void initState() {
    super.initState();
   
      context.read<GetMovieDatailsCubit>()
        .getMovieDatails( widget.movie.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.steal,
        appBar: AppBar(
          iconTheme: IconThemeData(
            color: AppColors.white,
          ),
          backgroundColor: AppColors.steal,
          title: CustomText(
            title:"Detail".tr(),
            fontsize: 20,
          ),
          centerTitle: true,
          actions: [
            GestureDetector(
              onTap: () {},
              child: Icon(
                Icons.bookmark,
                color: AppColors.white,
              ),
            ),
            SizedBox(
              width: 20.w,
            )
          ],
        ),
        body: BlocConsumer<GetMovieDatailsCubit, GetMovieDatailsState>(
          listener: (context, state) {
            // TODO: implement listener
          },
          
          builder: (context, state) {
            if(state is GetMovieDatailsLoading)
            {
              return  Center(
                child: CircularProgressIndicator(),
              );
            }
            if (state is GetMovieDatailsISucess) {
               return SingleChildScrollView(
                 child: DefaultTabController(
                   length: 3,
                   child: Column(
                           mainAxisAlignment: MainAxisAlignment.start,
                           children: [
                              Container(
                              
                                height: 450.h,
                                width: double.infinity,
                                child: Stack(
                                  
                                  alignment: Alignment.topCenter,
                                  children: [
                                   
                                     SizedBox(
                                      width: double.infinity,
                                       height: 350.h,
                                       child: Image.network(
                                       'https://image.tmdb.org/t/p/w500${widget.movie.backdropPath}',),),
                   
                   
                                            Positioned(
                                              top: 270.h,
                                              right: 41.w,
                                              child: Container(
                                                decoration:BoxDecoration(borderRadius: BorderRadius.circular(10),
                                                color: AppColors.steal,),
                                                
                                                 child: Row(
                                                  mainAxisSize: MainAxisSize.min,
                                                  children: [
                                                    Icon(
                                                      Icons.star_border,
                                                       color: AppColors.orange,
                                                          ),
                                                    SizedBox(
                                                       width: 3.w,
                                                    ),
                                                   CustomText(
                                                          title:   widget.movie.voteAverage.toStringAsFixed(1),
                                                          fontweight: FontWeight.w600,
                                                          fontsize: 16,
                                                        color: AppColors.orange,
                                                        ),
                                                  SizedBox(width: 2.w,)      
                                                  ],
                                                 ),
                                              ),
                                            ),                       
                                      Positioned(
                                        bottom: 0,
                                        left: 35.w,
                   
                                        child: Row(
                                          
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [
                                            
                                            SizedBox(
                                              
                                              child:ClipRRect(
                                                borderRadius: BorderRadius.circular(20),
                                                child: Image.network(
                                                    'https://image.tmdb.org/t/p/w500${widget.movie.posterPath}',
                                                    height: 200.h,
                                                    width: 120.w,
                                                ),
                                              ),
                                            ),
                                        
                                            SizedBox(width: 30.w),
                                             Padding(
                                               padding: EdgeInsets.only(top: 60.h),
                                               child: Container(
                                                 child: CustomText(
                                                        title:  widget.movie.title,
                                                        fontsize: 18,
                                                       fontweight: FontWeight.w600, 
                                                    ),
                                               ),
                                             ),
                                          ],
                                        ),
                                      ) ],),),
                                 SizedBox(height: 20.h,),
                                 Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                       Icon(
                                          Icons.calendar_today_outlined,
                                          color: AppColors.grey2,
                                        ),
                                        SizedBox(
                                             width: 10.w,
                                           ),
                                        CustomText( title:widget.movie.releaseDate.split('-')[0]),
                                         SizedBox(
                                          height:22.h,
                                          child: VerticalDivider(),
                                          ),
                                          Icon(
                                            Icons.access_time,
                                            color: AppColors.grey2,
                                              ),
                                          SizedBox(
                                            width: 10.w,
                                            ),
                                          CustomText(title: "${state.movieDetailsModel.runtime}" " Minutes".tr() ),
                                          SizedBox(
                                          height:22.h,
                                          child: VerticalDivider(),
                                          ),
                                          Icon(
                                              Icons.confirmation_num,
                                              color: AppColors.grey2,
                                               ),
                                         SizedBox(
                                             width: 10.w,
                                            ),
                                        CustomText(title:"${state.movieDetailsModel.genres.first.name}",),
                                  ],
                   
                                 ), 
                                 SizedBox(height: 30.h,)  ,                    
                                TabBar(
                                  dividerHeight: 0,
                                  unselectedLabelColor: AppColors.white,
                                  labelColor: AppColors.white,
                                  indicatorColor: AppColors.white,
                                  
                                  tabs:[
                                    Tab(text: "About Movie".tr(),),
                                    Tab(text: "Reviews".tr(),),
                                    Tab(text: "Cast".tr(),),
                                  ]),
                                  SizedBox(
                                    height: 400.h,
                                    child: TabBarView(
                                    
                                      children: [
                                       AboutMovie(movie: widget.movie),
                                        Reviews(movie:widget.movie),
                                        Cast(movie: widget.movie),
                                        
                                    ]),
                                  )
                                  
                              
                   
                              ],),
                 ),);}
                          
           if(state is GetMovieDatailsFailure)
           {
               return Center(
                child: Text(state.message),);
           }             
                         
          return Container();

          },
        ));
  }
}
