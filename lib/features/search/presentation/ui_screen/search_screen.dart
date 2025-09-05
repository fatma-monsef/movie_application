import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:movie_app/core/responsive/inject_responsive_info.dart';
import 'package:movie_app/core/themes/colors.dart';
import 'package:movie_app/core/utils/widgets/custom_text.dart';
import 'package:movie_app/core/utils/widgets/custom_text_form_field.dart';
import 'package:movie_app/features/search/presentation/controller/get_filtered_movie/cubit/get_filtered_movie_cubit.dart';

class SearchScreen extends StatelessWidget {
  TextEditingController searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.steal,
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Column(
        children: [
          SizedBox(
            height: 50.h,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              SizedBox.shrink(),
              CustomText(
                title: "search_placeholder".tr(),
              ),
              Icon(
                Icons.error_outline,
                size: 12.w,
                color: AppColors.white,
              )
            ],
          ),
          SizedBox(
            height: 30.h,
          ),
          CustomTextFormField(
            controller: searchController,
            hinttext: "search_placeholder".tr(),
            suffixIcon: Icon(Icons.search),
            onChanged: (p0) {
              context.read<GetFilteredMovieCubit>().getFilterdMovie(p0);
            },
          ),
          BlocConsumer<GetFilteredMovieCubit, GetFilteredMovieState>(
            listener: (context, state) {
              // TODO: implement listener
            },
            builder: (context, state) {
              if(state is GetFilteredMovieLoading)
              {
                return Center(
                  child: CircularProgressIndicator(),
                );
              }

              if (state is GetFilteredMovieSuccess) {
                 var movies = state.result.results;
  return Container(
    child: Expanded(
      child: ListView.separated(
        itemCount: movies.length,
        itemBuilder: (BuildContext context, int index) {
          return Row(
                children: [
                  SizedBox(
                            height: 200.h,
                            width: 70.w,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(14),
                              child: Image.network(
                                 movies[index].posterPath!= null
                            ? 'https://image.tmdb.org/t/p/w500/${movies[index].posterPath}'
                            : "https://images.unsplash.com/photo-1524985069026-dd778a71c7b4?w=500",
                                
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 10.w,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                               SizedBox(
                                
                                width: 170.w,
                                child: CustomText(

                                  title:  movies[index].title,
                                  
                                  fontweight: FontWeight.w500,
                                  fontsize: 14,
                                ),
                              ),
                              SizedBox(
                                height: 20.h,
                              ),
                               Row(
                                children: [
                                  Icon(

                                    Icons.star_border,
                                    size: 17.h,
                                    color: AppColors.orange,
                                  ),
                                  SizedBox(
                                    width: 5.w,
                                  ),
                                  CustomText(
                                   title:  movies[index].voteAverage.toString(),
                                    color: AppColors.orange,
                                    fontsize: 14,
                                  )
                                ],
                              ),
                              SizedBox(height: 5.h,),
                               Row(
                                children: [
                                  Icon(

                                    Icons.confirmation_num_outlined,
                                    size: 17.h,
                                    color: AppColors.white,
                                  ),
                                  SizedBox(
                                    width: 5.w,
                                  ),
                                  CustomText(
                                    title:   movies[index].genreIds.isEmpty?'100':
                                    movies[index].genreIds.first.toString(),
                                    color: AppColors.white,
                                    fontsize: 14,
                                  )
                                ],
                              ),
                              SizedBox(height: 5.h,),
                              Row(
                                children: [
                                  Icon(

                                    Icons.calendar_today_outlined,
                                    size: 17.h,
                                    color: AppColors.white,
                                    
                                  ),
                                  SizedBox(
                                    width: 5.w,
                                  ),
                                  CustomText(
                                     title:movies[index].releaseDate.toString(),
                                    color: AppColors.white,
                                    fontsize: 14,
                                  )
                                ],
                              ),
                               SizedBox(height: 5.h,),
                                Row(
                                children: [
                                  Icon(

                                    Icons.timelapse,
                                    size: 17.h,
                                    color: AppColors.white,

                                  ),
                                  SizedBox(
                                    width: 5.w,
                                  ),
                                  CustomText(
                                   title:  movies[index].voteCount.toString(),
                                    color: AppColors.white,
                                    fontsize: 14,
                                  )
                                ],
                              ),
                            ],
                          )
                ],
          );
                 }, separatorBuilder: (BuildContext context, int index) { 
                              return SizedBox(
                                height: 20.h,
                      );
         },
      ),
    ),
  );
}               
               if (state is GetFilteredMovieFailure) {
                return Center(
                  child: CustomText(
                    title: 'There is an Error:${state.message}',
                    maxLine: 4,
                    fontsize: 24.w,
                    fontweight: FontWeight.w600,
                  ),
                );
              }
              return Container(
                 child: Column(
                  children: [
                    SizedBox(
                      height: 200.h,
                    ),
                    SvgPicture.asset('assets/images/Group (1).svg'),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomText(
                          title: 'not_found_title'.tr(),
                          maxLine: 2,
                          fontweight: FontWeight.w600,
                          color: AppColors.white,
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    CustomText(
                     title:  'not_found_message'.tr(),
                      fontweight: FontWeight.w500,
                      fontsize: 12,
                      color: AppColors.grey2,
                    )
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
