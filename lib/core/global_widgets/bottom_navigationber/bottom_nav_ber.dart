
import 'package:e_commerce_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';

class BottomNavigationbarWidget {
  
  static Widget bottomNavigationBar({
    
    required Function() homeOnTap,
    required Function() tracOnTap,
    required Function() noteOnTap,
    required Function() profileOnTap,
    required String btInfo,
  }) {
    return Container(
      height: 110,
      width: double.infinity,
      decoration: BoxDecoration(  
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(40),
          topRight: Radius.circular(40),
        ),
        color: AppColors.bottomNavigationBarBgColor,
       
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
        bottomber_element(btnName: "Home", icon: Icons.home, onTap: homeOnTap ,btInfo: btInfo,
        btColor: btInfo == "Home" || btInfo == ""? AppColors.appYelloColor: AppColors.bottomNavigationBarBgColor,
        iconColor: btInfo == "Home"? AppColors.bottomNavigationBarBgColor: AppColors.whiteColor,
         ),
        bottomber_element(btnName: "Track ", icon: Icons.track_changes, onTap: tracOnTap ,btInfo: btInfo,
         btColor: btInfo == "Track"? AppColors.appYelloColor: AppColors.bottomNavigationBarBgColor,
        iconColor: btInfo == "Track"? AppColors.bottomNavigationBarBgColor: AppColors.whiteColor,
        
         ),
        bottomber_element(btnName: "Notes", icon: Icons.note, onTap: noteOnTap,btInfo: btInfo,
         btColor: btInfo == "Notes"? AppColors.appYelloColor: AppColors.bottomNavigationBarBgColor,
        iconColor: btInfo == "Notes"? AppColors.bottomNavigationBarBgColor: AppColors.whiteColor,
        
        
          ),
        bottomber_element(btnName: "Profile", icon: Icons.person, onTap: profileOnTap ,btInfo: btInfo,
         btColor: btInfo == "Profile"? AppColors.appYelloColor: AppColors.bottomNavigationBarBgColor,
        iconColor: btInfo == "Profile"? AppColors.bottomNavigationBarBgColor: AppColors.whiteColor,
        
        
         ),
       
        
      ],),
      
    );

  
  }

  static Widget bottomber_element({
    required IconData icon
    ,required String btnName,
    required String btInfo,
    required Color btColor,
    required Color iconColor,
    required Function() onTap,

   
    }) {
      print("btInfo $btInfo ");
    return InkWell(
      onTap: onTap,
      child: Container(
          height: 45,
          width: 80,
          decoration: BoxDecoration(
            color:  btColor,
            borderRadius: BorderRadius.circular(10)
            
          ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
        
        Icon(icon,color: iconColor,),
        //)
        SizedBox(width: 2,),
        Text(btnName,style: TextStyle(color: AppColors.bottomNavigationBarBgColor,fontSize: 12),),
      ],),
      
        ),
    );
  }

}