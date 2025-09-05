import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/responsive/inject_responsive_info.dart';
import 'package:movie_app/core/themes/colors.dart';
import 'package:movie_app/core/utils/widgets/custom_text.dart';
import 'package:movie_app/features/home/domain/entities/movie.dart';
import 'package:movie_app/features/movie_details/presentation/compontent/about_movie.dart';
import 'package:movie_app/features/movie_details/presentation/compontent/cast_widget.dart';
import 'package:movie_app/features/movie_details/presentation/compontent/reviews_widget.dart';
import 'package:movie_app/features/movie_details/presentation/get_movie_details/cubit/get_movie_datails_cubit.dart';
import 'package:movie_app/main.dart';

class MovieDetails extends StatefulWidget {
  final Movie movie;
  // ignore: non_constant_identifier_names
  const MovieDetails({required this.movie, super.key});

  @override
  State<MovieDetails> createState() => _MovieDetailsState();
}

class _MovieDetailsState extends State<MovieDetails> {
  bool isFavorite = false;
  @override
  void initState() {
    super.initState();
   
      context.read<GetMovieDatailsCubit>()
        .getMovieDatails( widget.movie.id);

        isFavorite = movieBox.containsKey(widget.movie.id);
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
            IconButton(
            icon: Icon(
              Icons.bookmark,
              color: isFavorite? AppColors.babyblue: Colors.white,
            ),
            onPressed: () {
              setState(() {
                isFavorite = !isFavorite;
              });

              if (isFavorite) {
                movieBox.put(widget.movie.id, widget.movie);
              } else {
                movieBox.delete(widget.movie.id);
              }
            },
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
                   child: Padding(
                     padding:  EdgeInsets.symmetric(horizontal: 5.w),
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
                                                right: 10.w,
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
                                          left: 5.w,
                     
                                          child: Row(
                                            
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            children: [
                                              
                                              SizedBox(
                                                
                                                child:ClipRRect(
                                                  borderRadius: BorderRadius.circular(10),
                                                  child: Image.network(
                                                      'https://image.tmdb.org/t/p/w500${widget.movie.posterPath}',
                                                      height: 200.h,
                                                      width: 60.w,
                                                       fit: BoxFit.fill,
                                                  ),
                                                ),
                                              ),
                                          
                                              SizedBox(width: 20.w),
                     
                                                 
                                                    
                                                Text(
                     
                                                           widget.movie.title,
                                                           style: TextStyle(
                                                            fontSize: 15,
                                                            color: AppColors.white,
                                                           ),
                                                           overflow: TextOverflow.ellipsis,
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
                                          CustomText( title:widget.movie.releaseDate.split('-')[0],fontsize: 13,),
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
                                            CustomText(title: "${state.movieDetailsModel.runtime}" " Minutes".tr(), fontsize: 13,),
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
                                          CustomText(title:"${state.movieDetailsModel.genres.first.name}",fontsize: 13,),
                                    ],
                     
                                   ), 
                                   SizedBox(height: 30.h,)  ,                    
                                  TabBar(
                                    dividerHeight: 0,
                                    unselectedLabelColor: AppColors.white,
                                    labelColor: AppColors.white,
                                    indicatorColor: AppColors.white,
                                    
                                    tabs:[
                                      Tab(child: CustomText(title: "About Movie".tr(),fontsize: 13,),),
                                      Tab(child: CustomText(title: "Reviews".tr(),fontsize: 13,),),
                                      Tab(child: CustomText(title:  "Cast".tr(),fontsize: 13,),),
                                    ]),
                                    SizedBox(
                                      height: 400.h,
                                      child: TabBarView(
                                      
                                        children: [
                                         AboutMovie(movie: widget.movie),
                                          Reviewswidget(reviewList:state.movieDetailsModel.reviews,),
                                          CastWidget(castList:state.movieDetailsModel.cast,),
                                          
                                      ]),
                                    )
                                    
                                
                     
                                ],),
                   ),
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
