import 'package:e_commerce_app/core/utils/app_colors.dart';
import 'package:e_commerce_app/core/utils/app_specer.dart';
import 'package:e_commerce_app/pages/my_order_page/bloc/order_bloc.dart';
import 'package:e_commerce_app/pages/my_order_page/data_model/my_order_data_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyOrderPage extends StatefulWidget {
  const MyOrderPage({super.key});

  @override
  State<MyOrderPage> createState() => _MyOrderPageState();
}

class _MyOrderPageState extends State<MyOrderPage> {
  @override
  void initState() {
    super.initState();
    context.read<OrderBloc>().add(FetchOrderData(userId: 1));
  }
  @override

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Orders"),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: DefaultTabController(
                        length: 4,
                                      
                        child: Column(
                          children: [
                            TabBar(
                              labelColor: AppColors.primaryColor,
                              unselectedLabelColor: Colors.grey,                              
                              dividerColor: Colors.transparent,
                              indicatorColor: AppColors.primaryColor,
                              tabs: const [
                                Tab(text: "All"),                                                             
                                Tab(text: "Shipped"),
                                Tab(text: "Delivered"),
                                Tab(text: "Cancelled"),
                              ],
                            ),
                            Expanded(
                              child: TabBarView(
                                      
                                children: [
                                  BlocBuilder<OrderBloc, OrderState>(builder: (context, state) {
                                    if (state is OrderLoading) {
                                      return Center(child: CircularProgressIndicator());
                                    } else if (state is OrderLoaded) {
                                      final orders = state.orderData;
                                      
    return ListView.builder(
      itemCount: state.orderData.length,
      itemBuilder: (context, index) {
        return Container(
          margin: EdgeInsets.all(10),
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                  Text("Order#${orders[index].orderNumber}"),
                  SizedBox(height: 5),
                  Text("D&T: ${orders[index].createdAt}"),
                ],),
                Spacer(),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.green[200],
                    borderRadius: BorderRadius.circular(5),
                    border: Border.all(color: Colors.green, width: 1),
                  ),
                  child: Text(
                    orders[index].status == "1" ?"Delivered" : "Shipped",
                    // "Delivered",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],),
              AppSpecer.hightSpecer(),
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: orders[index].product.length,
                itemBuilder: (context, idx) {

                  return  order_product_list(
                imagePath: orders[index].product[idx].image.toString(),
                pQuntity: orders[index].product[idx].quantity,
                productName: orders[index].product[idx].name.toString(),
                productPrice: orders[index].product[idx].price.toString(),
                
                );
                
              },),
              
              AppSpecer.hightSpecer(),
              Divider(),
              AppSpecer.hightSpecer(),
              Row(children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Total Amount"),
                    SizedBox(height: 5),
                    Text("${orders[index].totalAmount}", style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),),
                  ],
                ),
                Spacer(),
                ElevatedButton(
                  onPressed: () {
                    // Handle reorder action
                  },
                  child: Text("Reorder"),
                ),
              ],)
              
            ],
          ),
        );
      },
    );

                                    
                                    } else if (state is OrderError) {
                                      return Center(child: Text('Error: ${state.errorMessage}'));
                                    } else {
                                      return Center(child: Text('No Orders Found'));
                                    }
                                  }),
                                  Center(child: Text("Shipped Orders")),
                                  Center(child: Text("Delivered Orders")),
                                  Center(child: Text("Cancelled Orders")),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
    );
  }

  

  Widget order_product_list(
    {
    required String imagePath,
    required String productName,
    required int pQuntity,
    required String productPrice,
  }
  ) {
    return 
    
    Container(
      
      margin: EdgeInsets.only(bottom: 8),
      child: Row(children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey, width: 0.3),
                    borderRadius: BorderRadius.circular(8),
                    image: DecorationImage(
                      image: NetworkImage(
                        // "https://m.media-amazon.com/images/I/61LI5G00UNL._AC_UY218_.jpg",
                        imagePath
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
               
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      productName,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text("Quantity: $pQuntity"),
                    SizedBox(height: 5),
                    Text("Price: ₹$productPrice", style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryColor,
                    ),),
                  ],
                ),
              ],),
    );
  
  }
}