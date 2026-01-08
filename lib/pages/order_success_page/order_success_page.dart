import 'package:e_commerce_app/core/app_page_route/app_page_route.dart';
import 'package:e_commerce_app/core/utils/app_specer.dart';
import 'package:flutter/material.dart';

class OrderSuccessPage extends StatefulWidget {
  const OrderSuccessPage({super.key});

  @override
  State<OrderSuccessPage> createState() => _OrderSuccessPageState();
}

class _OrderSuccessPageState extends State<OrderSuccessPage> {

 @override
  void initState() {
    Future.delayed(Duration(seconds: 10), () {
      Navigator.pushReplacementNamed(context, AppPageRoute.bottomNavigationber);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        color: Colors.lightGreen,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          
          children: [
            Icon(Icons.check_circle_outline,color: Colors.white,size: 100,),
            AppSpecer.hightSpecer(),
            Text("Order Successful",style: TextStyle(fontSize: 48,fontWeight: FontWeight.w700,color: Colors.white),),
            


        ],),
      ),

    );
  }
}