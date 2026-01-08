import 'package:e_commerce_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';

class AppFonts {
  static  TextStyle font15Bold({
    Color color = AppColors.blackColor,
    double fontSize =15,
    FontWeight fontWeight = FontWeight.bold,
  }) => TextStyle(fontSize: fontSize, fontWeight: fontWeight , color: color );



  static  TextStyle font15Normal({
    Color color = AppColors.blackColor,
    double fontSize =15,
    FontWeight fontWeight = FontWeight.normal,
  }) => TextStyle(fontSize: fontSize, fontWeight: fontWeight , color: color );
  


}