import 'dart:async';

import 'package:e_commerce_app/core/app_constants/app_constants.dart';
import 'package:e_commerce_app/core/app_page_route/app_page_route.dart';
import 'package:e_commerce_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {

@override
  void initState() {
    // Future.delayed(Duration(seconds: 3), (){
    //   Navigator.pushReplacementNamed(context, AppPageRoute.loginPageRoute);
    // });
    Timer(Duration(seconds: 2), () async{
      print("init 1st call>>>>>>>>.");
      // String nextPage = AppPageRoute.loginPageRoute;
      SharedPreferences prefs = await SharedPreferences.getInstance();
      print("init 2nd call>>>>>>>>.");
      String userToken = prefs.getString(AppConstants.prefUserToken) ?? "";
      print("User Token in Splash Page: $userToken");
      print("init 3nd call>>>>>>>>.");
      if(userToken.isNotEmpty){
        // nextPage = AppPageRoute.bottomNavigationber;
      Navigator.pushReplacementNamed(context, AppPageRoute.bottomNavigationber);
      }else{
        Navigator.pushReplacementNamed(context,AppPageRoute.loginPageRoute);
      }
       
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        color: AppColors.primaryColor,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.shopping_bag, size: 100, color: Colors.white,),
            SizedBox(height: 20,),
            Text("E-Commerce App", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, ),)
          ],
        ),
      ),
    );
  }
}