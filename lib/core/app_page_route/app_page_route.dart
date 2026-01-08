import 'package:e_commerce_app/core/global_widgets/bottom_navigationber/bottom_navigationber.dart';
import 'package:e_commerce_app/pages/auth_page/login_page/login_page.dart';
import 'package:e_commerce_app/pages/auth_page/signup_page/signup_page.dart';

import 'package:e_commerce_app/pages/home_page/home_page.dart';
import 'package:e_commerce_app/pages/my_cart_page/my_cart_page.dart';
import 'package:e_commerce_app/pages/my_order_page/my_order_page.dart';
import 'package:e_commerce_app/pages/my_profile_page/my_profile_page.dart';
import 'package:e_commerce_app/pages/order_success_page/order_success_page.dart';
import 'package:e_commerce_app/pages/product_details_page/product_details_page.dart';

import 'package:e_commerce_app/pages/splash_page/splash_page.dart';
import 'package:flutter/material.dart';

class AppPageRoute {
  static const String splashScreen = "/";
  static const String signupPageRoute = "/signup";
  static const String loginPageRoute = "/login";
  static const String bottomNavigationber = "dashboardPage/";
  static const String homePageRoute = "/homepage";
  static const String cartPageRoute = "/cartpage";
  static const String productDetailsPage = "/productdetailspage";
  static const String profilePageRoute = "/profilepage";
  static const String myOrderPageRoute = "/myorderpage";
  static const String orderSuccessPage = "/orderSuccessPage";



  static Map<String, WidgetBuilder> routes = {
    splashScreen: (context) => const SplashPage(),
    signupPageRoute: (context) =>  SignupPage(),
    loginPageRoute: (context) =>  LoginPage(),
    homePageRoute: (context) =>  HomePage(),
    bottomNavigationber: (context) =>  DashboardPage(),
    cartPageRoute: (context) =>  MyCartPage(),
    productDetailsPage: (context) => const ProductDetailsPage(),
    profilePageRoute: (context) =>  MyProfilePage(),
    myOrderPageRoute: (context) =>  MyOrderPage(),
    orderSuccessPage: (context) =>  OrderSuccessPage(),

  };
}
