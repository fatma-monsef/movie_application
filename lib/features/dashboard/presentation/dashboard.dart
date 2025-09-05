import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/responsive/inject_responsive_info.dart';
import 'package:movie_app/core/themes/colors.dart';
import 'package:movie_app/features/favourite/presentation/ui_screens/favourite_screen.dart';
import 'package:movie_app/features/home/presentation/controller/now_played_cubit.dart/cubit/now_played_cubit.dart';
import 'package:movie_app/features/home/presentation/controller/slider_controller/cubit/slider_controller_cubit.dart';
import 'package:movie_app/features/home/presentation/ui_screens/home_screen.dart';
import 'package:movie_app/features/movie_details/presentation/get_movie_details/cubit/get_movie_datails_cubit.dart';
import 'package:movie_app/features/search/presentation/controller/get_filtered_movie/cubit/get_filtered_movie_cubit.dart';
import 'package:movie_app/features/search/presentation/ui_screen/search_screen.dart';

class Dashboard extends StatefulWidget {
  Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  final screens = [
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => SliderControllerCubit(),
        ),
        BlocProvider(
          create: (context) =>
          NowPlayedCubit()
            ..getNowPlayed()
        ),
        // BlocProvider(
        //   create: (context) => UpcomingCubit(),
        // ),
        BlocProvider(
          create: (context) => GetMovieDatailsCubit(),
        ),
       
    
      ],
      child: HomeScreen(),
    ),

    
  BlocProvider(
    create: (context) => GetFilteredMovieCubit(),
    child: SearchScreen(),
  ),
    FavouriteScreen(),
  ];

  int index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: screens[index],
      bottomNavigationBar: BottomNavigationBar(
        onTap: (value) {
          setState(() {
            index = value;
          });
          
        },
        iconSize: 40.h,
        currentIndex: index,
        unselectedItemColor: AppColors.grey2,
        backgroundColor: AppColors.steal,
        selectedItemColor: AppColors.babyblue,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.bookmark_border), label: ''),
        ],
      ),
    );
  }
}
