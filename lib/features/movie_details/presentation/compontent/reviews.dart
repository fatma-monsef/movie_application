
import 'package:flutter/material.dart';
import 'package:movie_app/core/responsive/inject_responsive_info.dart';
import 'package:movie_app/core/utils/widgets/custom_text.dart';
import 'package:movie_app/features/home/domain/entities/movie.dart';

class Reviews extends StatelessWidget
{
  
  final Movie movie;

  Reviews({super.key,required this.movie});
  @override
  Widget build(BuildContext context) {
   
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: 30.h),
      child: Column(
        children: [
          CustomText(title:movie.overview,fontsize: 15,
          fontweight: FontWeight.w500,
          )
        ],
      ),
    );
  }}