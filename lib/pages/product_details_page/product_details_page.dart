import 'package:e_commerce_app/core/app_constants/app_constants.dart';

import 'package:e_commerce_app/core/global_widgets/app_carousel_slider/app_carousel_slider.dart';
import 'package:e_commerce_app/core/utils/app_colors.dart';
import 'package:e_commerce_app/core/utils/app_specer.dart';

import 'package:e_commerce_app/pages/product_details_page/bloc/add_to_cart_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProductDetailsPage extends StatefulWidget {
  const ProductDetailsPage({super.key});

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  final List<String> imgList = [
    //   "https://i.postimg.cc/fLBgpjBF/Bowl.png",
    // "https://i.postimg.cc/D0Npyfkh/Bucket.png",
    // "https://i.postimg.cc/d33SYkf8/Combo.png"
  ];

  List<Color> mColors = [Colors.black, Colors.blue, Colors.orange, Colors.red];
  int index = 0;
  int initialValue = 1;
  String userId = "";
  bool isAddedToCart = false;

  @override
  void initState() {
   getUserId().then((value) {
      setState(() {
        userId = value;
        print("userId : $userId");
      });
    });
    super.initState();
  }

 Future<String> getUserId()async{
  SharedPreferences prefs = await SharedPreferences.getInstance();
   userId =  prefs.getString(AppConstants.prefUserId).toString();
  print("userId c: $userId");
 
    return userId;
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map;
    imgList.add(args["image"]);
    return Scaffold(
      floatingActionButton: Container(
        height: 60,
        width: MediaQuery.of(context).size.width - 80,
        margin: EdgeInsets.symmetric(horizontal: 20),
        padding: EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: AppColors.blackColor,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          children: [
            StatefulBuilder(
              builder: (context, ss) {
                return Row(
                  children: [
                    Container(
                      height: 40,
                      width: 120,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          InkWell(
                            onTap: () {
                              ss(() {
                                initialValue--;
                                if (initialValue < 1) {
                                  initialValue = 1;
                                }
                                print(initialValue);
                              });
                            },
                            child: Icon(Icons.remove, color: Colors.white),
                          ),
                          Text(
                            initialValue.toString(),
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              ss(() {
                                initialValue++;
                                print(initialValue);
                              });
                            },
                            child: Icon(Icons.add, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
            Spacer(),
            BlocConsumer<AddToCartBloc, AddToCartState>(
              listenWhen: (previous, current) {
                return previous != current;
              },
              buildWhen: (previous, current) {
                return previous != current;
              },
              listener: (context, state) {
                if (state is AddToCartLoading){
                  isAddedToCart = true;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Adding To Cart..."),
                      backgroundColor: Colors.grey,
                    ),
                  );
                }
                else if (state is AddToCartError) {
                  isAddedToCart = false;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(state.errorMessage),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
                else if (state is AddToCartSuccess) {
                  isAddedToCart = false;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Added To Cart Successfully"),
                      backgroundColor: Colors.green,
                    ),
                  );
                }
              },
              builder: (context, state) {
                return InkWell(
                  onTap: () {
                    // Navigator.pushNamed(context, AppPageRoute.cartPageRoute);
                    print("id : ${args["id"]}");
                    print("id : ${args["id"].runtimeType}");
                    print("userId : $userId");
                    print("userId : ${userId.runtimeType}");
                    print("quantity : $initialValue");
                    print("quantity : ${initialValue.runtimeType}");
                     isAddedToCart = true;

                    context.read<AddToCartBloc>().add(
                       AddToCart(
                        productId: int.parse(args["id"]) , 
                        userId: int.parse(userId) ,
                        quantity: initialValue,
                        )
                    );
                    
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.primaryColor,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    child: Text(
                     isAddedToCart == false ? "Add to Cart" : "Wait...",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                children: [
                  AppSpecer.hightSpecer(),
                  Row(
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Icon(Icons.arrow_back_ios_new),
                      ),
                      Spacer(),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          InkWell(onTap: () {}, child: Icon(Icons.share)),
                          SizedBox(width: 15),
                          InkWell(
                            onTap: () {},
                            child: Icon(Icons.favorite_border),
                          ),
                        ],
                      ),
                    ],
                  ),
                  AppSpecer.hightSpecer(),
                  SizedBox(
                    height: 300,
                    width: double.infinity,

                    child: CarouselWithIndicatorDemo(imageList: imgList),
                  ),
                ],
              ),
            ),
            AppSpecer.hightSpecer(),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppSpecer.hightSpecer(),
                      Text(
                        args["name"],
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      AppSpecer.hightSpecer(5),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "₹${args["price"]}",
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),

                              SizedBox(height: 5),
                              Row(
                                children: [
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 10,
                                    ),
                                    height: 30,
                                    // width: 100,
                                    decoration: BoxDecoration(
                                      color: Colors.grey[200],
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(Icons.star, color: Colors.red),
                                        SizedBox(width: 5),
                                        Text(
                                          "4.5",
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Text(
                                    "(320 Reviews)",
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.normal,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Spacer(),
                          SizedBox(width: 10),
                          Text(
                            "Seller : Seller Name",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                      AppSpecer.hightSpecer(),
                      Text(
                        "Color",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      AppSpecer.hightSpecer(10),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: StatefulBuilder(
                          builder: (context, ss) {
                            return Row(
                              children: [
                                ...mColors.map((color) {
                                  return InkWell(
                                    onTap: () {
                                      ss(() {
                                        index = mColors.indexOf(color);
                                        print(index);
                                      });
                                    },
                                    child: Container(
                                      margin: EdgeInsets.only(left: 3),
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: index == mColors.indexOf(color)
                                              ? color
                                              : Colors.transparent,
                                          width: 2,
                                        ),
                                      ),
                                      child: Container(
                                        margin: EdgeInsets.all(1.5),
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: color,
                                        ),
                                      ),
                                    ),
                                  );
                                }),
                              ],
                            );
                          },
                        ),
                      ),

                      Expanded(
                        child: SizedBox(
                          child: DefaultTabController(
                            length: 3,

                            child: Column(
                              children: [
                                TabBar(
                                  labelColor: AppColors.primaryColor,
                                  unselectedLabelColor: Colors.grey,
                                  mouseCursor: MouseCursor.uncontrolled,
                                  dividerColor: Colors.transparent,
                                  indicatorColor: AppColors.primaryColor,
                                  tabs: const [
                                    Tab(text: "Discription"),
                                    Tab(text: "Specification"),
                                    Tab(text: "Reviews"),
                                  ],
                                ),
                                Expanded(
                                  child: TabBarView(
                                    children: [
                                      Center(
                                        child: Text("Discription Content"),
                                      ),
                                      Center(
                                        child: Text("Specification Content"),
                                      ),
                                      Center(child: Text("Reviews Content")),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
