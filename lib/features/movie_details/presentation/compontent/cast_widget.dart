



import 'package:flutter/material.dart';
import 'package:movie_app/core/responsive/inject_responsive_info.dart';
import 'package:movie_app/core/utils/widgets/custom_text.dart';
import 'package:movie_app/features/home/domain/entities/cast_model.dart';

class CastWidget extends StatelessWidget
{
  
  final List<Cast>? castList;

  const CastWidget({super.key,required this.castList});
  @override
  Widget build(BuildContext context) {
   
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: 30.h),
      child:GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: .2 , 
        crossAxisSpacing: .2, 
        
        ),
        itemCount: castList?.length,
        itemBuilder: (BuildContext context, int index) {
          
          return Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(50),
                  child: Image.network(
                     castList?[index].profilePath != null
                      ? "https://image.tmdb.org/t/p/w500${castList?[index].profilePath}"
                      : "https://via.placeholder.com/150",
                          width: 70.w,
                          height: 150.h,
                          fit: BoxFit.cover,
                  ),

                ),
                SizedBox(
                  height: 15.h,
                ),
                CustomText(title: castList![index].name)
              ],
          );
        },
      ),
    );
  }}