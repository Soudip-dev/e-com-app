import 'package:flutter/material.dart';

class DumyPage extends StatelessWidget {
  const DumyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        color: Colors.tealAccent,
        child: Center(child: Text("Empty Page",style: TextStyle(fontSize: 50,color: Colors.black,fontWeight: FontWeight.bold),),),
      ),
    );
  }
}