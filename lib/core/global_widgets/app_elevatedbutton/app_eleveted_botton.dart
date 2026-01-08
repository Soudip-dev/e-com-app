import 'package:e_commerce_app/core/utils/app_colors.dart';
import 'package:e_commerce_app/core/utils/app_font.dart';

import 'package:flutter/material.dart';

class AppElevetedButton extends StatelessWidget {
  final String text;
  final VoidCallback ? onPressed;
  const AppElevetedButton({super.key, required this.text,  this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        minimumSize: const Size(double.infinity, 50),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 18,color: Colors.white,fontWeight: FontWeight.bold),
        // style: AppFonts.appNormalFont25(color: Colors.white, fontSize: 20),
      ),
    );
  }
}
