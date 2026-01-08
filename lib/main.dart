import 'package:e_commerce_app/core/app_page_route/app_page_route.dart';
import 'package:e_commerce_app/core/services/api_services/api_services.dart';
import 'package:e_commerce_app/pages/auth_page/bloc/bloc/user_bloc.dart';
import 'package:e_commerce_app/pages/home_page/bloc/category_bloc/bloc/category_bloc.dart';
import 'package:e_commerce_app/pages/home_page/bloc/product_bloc/bloc/product_bloc.dart';
import 'package:e_commerce_app/pages/my_cart_page/bloc/cart_list_bloc.dart';
import 'package:e_commerce_app/pages/my_order_page/bloc/order_bloc.dart';
import 'package:e_commerce_app/pages/my_profile_page/bloc/profile_page_bloc.dart';
import 'package:e_commerce_app/pages/product_details_page/bloc/add_to_cart_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp( MultiBlocProvider(providers: [
    BlocProvider(create: (context) => UserBloc(apiService: APIService()), ),
    BlocProvider(create: (context) => ProductBloc(apiService: APIService()), ),
    BlocProvider(create: (context) => CategoryBloc(apiService: APIService()), ),
    BlocProvider(create: (context)=> ProfilePageBloc(apiService: APIService()), ),
    BlocProvider(create: (context)=> OrderBloc(apiService: APIService()), ),
    BlocProvider(create: (context)=> CartListBloc(apiService: APIService()), ),
    BlocProvider(create: (context)=> AddToCartBloc(apiService: APIService()), ),


  ], child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData( colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: AppPageRoute.splashScreen,
      routes: AppPageRoute.routes,
      // home: const HomePage(),
    );
  }
}
