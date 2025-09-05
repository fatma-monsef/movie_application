import 'package:carousel_slider/carousel_slider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/responsive/inject_responsive_info.dart';
import 'package:movie_app/core/themes/colors.dart';
import 'package:movie_app/core/utils/widgets/custom_text.dart';
import 'package:movie_app/core/utils/widgets/custom_text_form_field.dart';
import 'package:movie_app/features/home/components/now_playing.dart';
import 'package:movie_app/features/home/components/popular.dart';
import 'package:movie_app/features/home/components/top_rated.dart';
import 'package:movie_app/features/home/components/upcoming.dart';
import 'package:movie_app/features/home/presentation/controller/popular_cubit/cubit/popular_cubit.dart';
import 'package:movie_app/features/home/presentation/controller/slider_controller/cubit/slider_controller_cubit.dart';
import 'package:movie_app/features/home/presentation/controller/top_rated/cubit/top_rated_cubit.dart';
import 'package:movie_app/features/home/presentation/controller/upcomnig_cubit/cubit/upcoming_cubit.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    context.read<SliderControllerCubit>().getSliderImage();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.steal,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.h),
        child: SafeArea(
            child: BlocConsumer<SliderControllerCubit, SliderControllerState>(
          listener: (context, state) {
            // TODO: implement listener
          },
          builder: (context, state) {
            if (state is SliderControllerLoading) {
              return Center(
                child: CircularProgressIndicator(),
              );
            }
            if (state is SliderControllerSucess) {
              var images = state.images;
              return DefaultTabController(
                length: 4,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        title: "what_to_watch".tr(),
                      ),
                      SizedBox(
                        height: 30.h,
                      ),
                      CustomTextFormField(
                        hinttext: "search_placeholder".tr(),
                        suffixIcon: Icon(Icons.search),
                        
                      ),
                      SizedBox(
                        height: 25.h,
                      ),
                      CarouselSlider.builder(
                          itemCount: images.length,
                          itemBuilder: (context, index, realIndex) {
                            return ClipRRect(
                              borderRadius: BorderRadiusGeometry.circular(25),
                              child: Container(
                                margin: EdgeInsets.symmetric(horizontal: 4.w),
                                child: Image.network(
                                  'https://image.tmdb.org/t/p/w500${images[index]}',
                                  fit: BoxFit.fill,
                                  width: 175.w,
                                ),
                              ),
                            );
                          },
                          options: CarouselOptions(
                            autoPlayCurve: Curves.linear,
                            aspectRatio: 0.9,
                            viewportFraction: .5,
                            height: 350.h,
                            autoPlay: true,
                          )),
                      SizedBox(
                        height: 50.h,
                      ),
                      TabBar(
                          dividerHeight: 0,
                          unselectedLabelColor: AppColors.white,
                          labelColor: AppColors.white,
                          indicatorColor: AppColors.white,
                          tabs: [
                            Tab(child: Text( "now_playing".tr(),style: TextStyle(fontSize: 14),),),
                            Tab(child: Text("upcoming".tr(),style: TextStyle(fontSize: 14,),maxLines: 1,overflow: TextOverflow.ellipsis,)),
                            Tab(child: Text("top_rated".tr(),style: TextStyle(fontSize: 14),),),
                            Tab(child: Text( "popular".tr(),style: TextStyle(fontSize: 14),),),
                          ]),
                      Container(
                        height: 350.h,
                        child: TabBarView(children: [
                          NowPlaying(),
                          BlocProvider(
                            create: (context) => UpcomingCubit(),
                            child: UpComing(),
                          ),
                          BlocProvider(
                            create: (context) => TopRatedCubit(),
                            child: TopRated(),
                          ),
                          BlocProvider(
                            create: (context) => PopularCubit(),
                            child: Popular(),
                          ),
                        ]),
                      ),
                    ],
                  ),
                ),
              );
            }
            if (state is SliderControllerFailure) {
              return Center(
                child: Text(state.message),
              );
            }

            return Container();
          },
        )),
      ),
    );
  }
}
