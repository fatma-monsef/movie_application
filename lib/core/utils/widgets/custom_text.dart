import 'package:flutter/material.dart';
import 'package:movie_app/core/themes/colors.dart';

class CustomText extends StatelessWidget
{
  final String title;
  final int? maxLine;
  final double? fontsize;
  final FontWeight? fontweight;
  final TextAlign?  textAlign;
  final Color? color;
  const CustomText({super.key, required this.title,this.color,this.fontsize,this.fontweight, this.maxLine,this.textAlign});
  @override
  Widget build(BuildContext context) {
    
       return Text(
          title,
          style: TextStyle(
            fontSize: fontsize??16,
            fontWeight: fontweight??FontWeight.w700,
            color: color??AppColors.white,
            
          ),
          textAlign: textAlign,
          softWrap: true,
           maxLines: maxLine,
           overflow: TextOverflow.ellipsis,
       );
  }

}