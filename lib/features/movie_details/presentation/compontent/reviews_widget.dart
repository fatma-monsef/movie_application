
import 'package:flutter/material.dart';
import 'package:movie_app/core/responsive/inject_responsive_info.dart';
import 'package:movie_app/core/themes/colors.dart';
import 'package:movie_app/core/utils/widgets/custom_text.dart';
import 'package:movie_app/features/home/domain/entities/review_model.dart';


class Reviewswidget extends StatelessWidget
{
  
 final List<Review>? reviewList;

  Reviewswidget({super.key,required this.reviewList});
  @override
  Widget build(BuildContext context) {
   final reviews = reviewList ?? [];
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: 30.h),
      child: 
        
          SizedBox(
            height: 300.h,
            child: ListView.separated(
              itemCount: reviewList!.length,
              itemBuilder: (BuildContext context, int index) {
                final review = reviews[index];
                return Container(
     
                 
                  child: Row(
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(30),
                            child: Image.network(
                              review.userImage != null
                            ? "https://image.tmdb.org/t/p/w500${review.userImage}"
                            : "https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=500",
                                width: 25.w,
                                height: 50.h,
                                fit: BoxFit.cover,
                                              ),
                              
                          ),  
                          SizedBox(height: 10.h,),
                          CustomText(title:  "${review.rating}",fontsize: 10,color:AppColors.babyblue,),
                        ],
                       
                      ),
                       SizedBox(width: 10.w,),
                       Expanded(
                         child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                           child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                               CustomText(title:  review.userName,fontsize: 13,maxLine: 1,),
                               CustomText(title:  review.comment,fontsize: 10,maxLine: 4,),
                            ],
                           ),
                         ),
                       )
                    ],
                  ),
                );
              }, separatorBuilder: (BuildContext context, int index) { 
                  return SizedBox(
                    height: 20.h,
                  );
                  
               },
            ),
          ),
    
   
    );
  }}