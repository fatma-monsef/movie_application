import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/responsive/inject_responsive_info.dart';
import 'package:movie_app/core/themes/colors.dart';
import 'package:movie_app/features/dashboard/presentation/dashboard.dart';
import 'package:movie_app/features/home/components/top_rated.dart';
import 'package:movie_app/features/home/presentation/controller/now_played_cubit.dart/cubit/now_played_cubit.dart';
import 'package:movie_app/features/home/presentation/controller/slider_controller/cubit/slider_controller_cubit.dart';

import 'package:movie_app/features/home/presentation/ui_screens/home_screen.dart';


class OnboardingScreen extends StatefulWidget
{
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  
  @override 

   void initState() {
    Future.delayed(Duration(seconds: 2), () {
      Navigator.pushReplacement(context, MaterialPageRoute(
        builder: (context) =>Dashboard(),

          // MultiBlocProvider(
          //   providers: [
          //     BlocProvider(
          //       create: (context) => SliderControllerCubit(),
          //     ),
          //     BlocProvider(
          //       create: (context) => NowPlayingCubit()..getNowPlaying(),
          //     ),
          //     BlocProvider(
          //       create: (context) => UpcomingCubit(),
          //     ),
          //     BlocProvider(create: (context) => GetMovieDetailsCubit(),)
          //   ],
          //   child: HomeScreen(),
          // )
      ));
    },);
  }

  @override
  Widget build(BuildContext context) {
     
       return Scaffold(
        backgroundColor: AppColors.steal,
         body: Center(
          child: Image.asset(
            "assets/images/popcorn 1.png",
             height:300.h,),
         ),
       );

  }
}
