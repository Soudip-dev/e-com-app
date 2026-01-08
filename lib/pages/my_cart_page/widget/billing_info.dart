import 'dart:developer';

import 'package:e_commerce_app/core/global_widgets/alert_dialog_box/app_alert_dialog_box.dart';
import 'package:flutter/material.dart';

class BillingInfo extends StatefulWidget {
  final int subtotalPrice;
   BillingInfo({super.key, required this.subtotalPrice});

   

  @override
  State<BillingInfo> createState() => _BillingInfoState();
}

class _BillingInfoState extends State<BillingInfo> {
  String couponCode = "Add Coupon Code";

  TextEditingController couponController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return   Expanded(flex: 3, child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: Offset(0, 3), // changes position of shadow
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                StatefulBuilder(
                  builder: (context,ss) {
                    return Container(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      width: double.infinity,
                      height: 50,
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(30),color: Colors.grey.shade200),
                      child: Row(children: [
                        
                        Icon(Icons.local_offer_outlined,color: Colors.grey,),
                        SizedBox(width: 10,),
                        InkWell(
                          onTap: ()async{
                          await  AppAlertDialogBox.showMyDialog(
                              context: context, 
                              title: "Add Coupon", 
                              content: "Enter your coupon code below to get discount", 
                              textField: TextField(
                                controller: couponController,
                                
                                decoration: InputDecoration(
                                  hintText: "Coupon Code",
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10)
                                  )
                                ),
                              ), 
                              normalText: Text("Have a great day!"), 
                              onTab: (){
                                log("Approve Tapped, Coupon Code: ${couponController.text}");
                                Navigator.pop(context);
                                setState(() {
                                  
                                });
                              }
                            );
                          },
                          child: Text(couponController.text.isNotEmpty ? couponController.text :"Add Coupon Code",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w700,color: Colors.grey),),
                        ),
                        Spacer(),
                        SizedBox(
                          height: 35,
                          width: 100,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              // backgroundColor: AppColors.primaryColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30)
                              )
                            ),
                            onPressed: (){
                              print("Apply Coupon Tapped");
                              couponCode= "Add Coupon Code";
                              ss((){});
                              couponController.clear();
                              
                            }, child: Text("Apply")))
                      ],)
                    );
                  }
                ),
                SizedBox(height: 20,),
                 Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Subtotal Price",style: TextStyle(fontSize: 18,fontWeight: FontWeight.w700,color: Colors.grey),),
                    Text(widget. subtotalPrice.toString(),style: TextStyle(fontSize: 18,fontWeight: FontWeight.w700,color: Colors.grey),),
                  ],
                ),
                SizedBox(height: 20,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Total Price",style: TextStyle(fontSize: 20,fontWeight: FontWeight.w700),),
                    Text(widget.subtotalPrice.toString(),style: TextStyle(fontSize: 20,fontWeight: FontWeight.w700),),
                  ],
                ),
                SizedBox(height: 20,),
                
              ],
            ),
          ));
  }
}