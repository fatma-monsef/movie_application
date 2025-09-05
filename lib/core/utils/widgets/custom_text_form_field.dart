import 'package:flutter/material.dart';
import 'package:movie_app/core/themes/colors.dart';

class CustomTextFormField extends StatelessWidget
{
      const CustomTextFormField({
        super.key,
        this.controller,
        this.readOnly = false,
        this.hinttext,
        this.ontap,
        this.onChanged,
        this.suffixIcon,});

        final bool? readOnly;
        final String? hinttext;
        final void Function()? ontap;
        final Widget? suffixIcon;
        final  TextEditingController? controller;
        final Function(String)? onChanged;

  @override
  Widget build(BuildContext context) {
      
      return TextFormField(
      controller: controller,
      onChanged: onChanged,
      readOnly: readOnly!,
      cursorColor: AppColors.white,
      decoration: InputDecoration(
          suffixIcon: suffixIcon,
          hintText: hinttext
          ,hintStyle: TextStyle(
            color: AppColors.grey2),
          filled: true,
          fillColor: AppColors.grey,
          border: OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.circular(16))),
      onTap: ontap,
    );
  }
  
}