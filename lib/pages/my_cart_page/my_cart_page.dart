import 'package:e_commerce_app/core/app_constants/app_constants.dart';
import 'package:e_commerce_app/core/app_page_route/app_page_route.dart';
import 'package:e_commerce_app/core/global_widgets/alert_dialog_box/app_alert_dialog_box.dart';
import 'package:e_commerce_app/core/utils/app_colors.dart';
import 'package:e_commerce_app/pages/my_cart_page/bloc/cart_list_bloc.dart';
import 'package:e_commerce_app/pages/my_cart_page/widget/billing_info.dart';
import 'package:e_commerce_app/pages/my_cart_page/widget/decrement_button.dart';
import 'package:e_commerce_app/pages/my_cart_page/widget/delete_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MyCartPage extends StatefulWidget {
  MyCartPage({super.key});

  @override
  State<MyCartPage> createState() => _MyCartPageState();
}

class _MyCartPageState extends State<MyCartPage> {
  Future<String> getUserId() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    userId = prefs.getString(AppConstants.prefUserId).toString();
    print("userId c: $userId");

    return userId;
  }

  String userId = "";
  int initialValue = 1;
  int productId = 0;
  int cartItemId = 0;
  String cartQuantity = "";
  int subtotalPrice = 0;

  @override
  void initState() {
    context.read<CartListBloc>().add(FetchCartList());
    getUserId().then((value) {
      setState(() {
        userId = value;
        print("userId : $userId");
      });
    });
    super.initState();
  }

  int cartItemPrice = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Cart'), centerTitle: true),
      floatingActionButton: BlocConsumer<CartListBloc, CartListState>(
        listenWhen: (previous, current) {
          return previous != current;
        },
        buildWhen: (previous, current) {
          return previous != current;
        },
        listener: (context, state) {
          if (state is OrderCreateLoading) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("Getting Order..."),
                backgroundColor: Colors.grey,
              ),
            );
          }
          if (state is OrderCreated) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  state.message,
                  style: TextStyle(color: Colors.black),
                ),
                backgroundColor: Colors.white,
              ),
            );
            Navigator.pushReplacementNamed(
              context,
              AppPageRoute.orderSuccessPage,
            );
          }

          if (state is OrderCreateError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          return InkWell(
            onTap: () {
              

              context.read<CartListBloc>().add(
                CreateOrder(
                  productId: productId,
                  status: 1,
                  userId: int.parse(userId),
                ),
              );
            },
            child: Container(
              height: 60,
              width: MediaQuery.of(context).size.width - 80,
              margin: EdgeInsets.symmetric(horizontal: 20),
              padding: EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: AppColors.primaryColor,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Center(
                child: Text(
                  "Checkout",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          );
        },
      ),
      body: Column(
        // mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 5,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: SizedBox(
                child: BlocConsumer<CartListBloc, CartListState>(
                  listener: (context, state) {
                    if (state is CartItemRemoveLoading) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Removing Item..."),
                          backgroundColor: Colors.grey,
                        ),
                      );
                    }
                    if( state is DecrementQuantityLoading){
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Decrementing..."),
                          backgroundColor: Colors.grey,
                        ),
                      );

                    }
                    if (state is CartItemRemoved) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(state.message),
                          backgroundColor: Colors.green,
                        ),
                      );
                      context.read<CartListBloc>().add(FetchCartList());
                    }
                    if (state is DecrementQuantitySuccess) {
                       ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(state.message),
                          backgroundColor: Colors.green,
                        ),
                      );
                      context.read<CartListBloc>().add(FetchCartList());
                    

                    }
                    if (state is CartItemRemoveError) {
                       ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(state.errorMessage),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                    if (state is DecrementQuantityError) {
                       ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(state.errorMessage),
                          backgroundColor: Colors.red,
                        ),
                      );

                    }
                  },
                  builder: (context, state) {
                    if (state is CartListLoading) {
                      return Center(child: CircularProgressIndicator());
                    } else if (state is CartListLoaded) {
                      
                      return ListView.builder(
                        itemCount: state.cartItems.length,
                        itemBuilder: (context, index) {
                          print("subtotal : ${state.subTotal}");
                          subtotalPrice = int.parse(state.subTotal.toString());
                          productId = state.cartItems[index].productId;
                          cartItemId = state.cartItems[index].id;
                          cartQuantity = state.cartItems[index].quantity.toString();

                          return cart_item(
                            productName: state.cartItems[index].name.toString(),
                            productQuntity: int.parse(
                              state.cartItems[index].quantity.toString(),
                            ),
                            productPrice: state.cartItems[index].price
                                .toString(),
                            imagePath: state.cartItems[index].image.toString(),
                          );
                        },
                      );
                    } else if (state is CartListError) {
                      return Center(child: Text(state.errorMessage));
                    }
                    return SizedBox(child: Center(child: Text("Empty Cart")));
                  },
                ),
              ),
            ),
          ),
          BillingInfo(
            subtotalPrice: subtotalPrice,
          ),
        ],
      ),
    );
  }

  Widget cart_item({
    required String productName,
    required int productQuntity,
    required String productPrice,
    required String imagePath,
  }) {
    cartItemPrice = int.parse(productPrice) * productQuntity;

    return Container(
      height: 140,
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 15),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
      child: Row(
        children: [
          Container(
            height: 120,
            width: 120,
            margin: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              image: DecorationImage(
                image: NetworkImage(imagePath),
                fit: BoxFit.cover,
                alignment: Alignment.center,
              ),
              borderRadius: BorderRadius.all(Radius.circular(12)),
            ),
          ),

          Expanded(
            child: Container(
              child: Row(
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        productName,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "Quantity: $productQuntity",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Price: ₹$productPrice",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                  Spacer(),
                  Padding(
                    padding: const EdgeInsets.only(right: 5),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        DeleteButton(
                          cartItemId: cartItemId,
                        ),
                      //  decrement button
                       DecrementButton(
                          userId: userId,
                          productId: productId,
                          cartQuantity: cartQuantity,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
