import 'package:flutter/material.dart';

class WishListPage extends StatelessWidget {
  const WishListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        color: Colors.pinkAccent,
        child: Center(child: Text("Wishlist Page",style: TextStyle(fontSize: 50,color: Colors.white,fontWeight: FontWeight.bold),),),
      ),
    );
  }
}