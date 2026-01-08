import 'package:e_commerce_app/core/app_constants/app_constants.dart';
import 'package:e_commerce_app/core/app_page_route/app_page_route.dart';
import 'package:e_commerce_app/core/global_widgets/app_carousel_slider/app_carousel_slider.dart';

import 'package:e_commerce_app/core/utils/app_specer.dart';
import 'package:e_commerce_app/pages/home_page/bloc/category_bloc/bloc/category_bloc.dart';
import 'package:e_commerce_app/pages/home_page/bloc/product_bloc/bloc/product_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> mBannerUrls = [
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcShU5RGj0QW-aK-Aqe-_BpNB8EiJw6pZkwgtw&s",
    "https://static.vecteezy.com/system/resources/previews/014/295/515/non_2x/end-of-year-sale-banner-template-design-big-sale-event-on-red-background-social-media-shopping-online-vector.jpg",
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQoQigxZ4yA8MVK-3-mjzDrsm1kQZtSX-1N8g&s",
  ];

  List<Color> mColors = [
    Colors.black,
    Colors.blue,
    Colors.orange,
    Colors.red,
    Colors.black,
    Colors.blue,
    Colors.orange,
    Colors.red,
  ];
 bool isFavorite = false;
 String userName =  "";
  @override
  initState() {
    super.initState();
    context.read<CategoryBloc>().add(FetchCategories());
    context.read<ProductBloc>().add(FetchProducts());
    
  Future.delayed(Duration(seconds: 3),(){
    getUserName();
    setState(() {
      
    });
  });
  }
  getUserName() async {
    print("Home user name first alfabate called");
    SharedPreferences prefs = await SharedPreferences.getInstance();
     userName = prefs.getString(AppConstants.prefUserName).toString();
     print("home user name: $userName");
     
     }
  
  @override
  Widget build(BuildContext context) {
   
    return Scaffold(
      appBar: AppBar(
        title: const Text(''),
        centerTitle: true,
        leading: Icon(Icons.grid_view_rounded),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Icon(Icons.notifications),
                SizedBox(width: 10),
                CircleAvatar(
                  radius: 15,
                  child: Text(
                    userName.toUpperCase(),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  // backgroundImage: NetworkImage(
                  //   "https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8cHJvZmlsZSUyMHBpY3R1cmV8ZW58MHx8MHx8fDA%3D&w=1000&q=80",
                  // ),
                ),
              ],
            ),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              upper_search_section(),
              AppSpecer.hightSpecer(),
              SizedBox(
                height: 200,
                width: double.infinity,

                child: CarouselWithIndicatorDemo(imageList: mBannerUrls),
              ),
              AppSpecer.hightSpecer(),
              Row(
                children: [
                  Text(
                    "Popular Categories",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Spacer(),
                  Text("", style: TextStyle(fontSize: 16, color: Colors.blue)),
                ],
              ),
              AppSpecer.hightSpecer(),
              SizedBox(
                height: 120,
                child: BlocBuilder<CategoryBloc, CategoryState>(
                  builder: (context, state) {
                    if (state is CategoryLoading) {
                      return Center(child: CircularProgressIndicator());
                    }
                    if (state is CategoryError) {
                      return Center(child: Text(state.errorMessage));
                    }
                    if (state is CategoryLoaded) {
                      return ListView.builder(
                        itemCount: state.mCategory.length,
                        scrollDirection: Axis.horizontal,

                        itemBuilder: (_, index) {
                          return InkWell(
                            onTap: () {
                              context.read<ProductBloc>().add(FetchProducts(
                                categoryId: state.mCategory[index].id,
                              ));
                                showBottomSheet(context: context, builder: (context) {
                        return Container(
                          // height: 500,
                          padding: EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(25),
                              topRight: Radius.circular(25),
                            ),
                            color: Colors.white,
                          ),
                          child:  BlocBuilder<ProductBloc, ProductState>(
                builder: (context, state) {
                  if (state is ProductLoading) {
                    return Center(child: CircularProgressIndicator());
                  }
                  if (state is ProductError) {
                    return Center(child: Text(state.errorMessage));
                  }
                  if (state is ProductLoaded) {
                    return GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 11,
                      crossAxisSpacing: 11,
                      childAspectRatio: 8 / 9,
                    ),  
                    itemCount: state.mProductData.length,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return on_tap_product_card(
                        context,
                        id: state.mProductData[index].id.toString(),
                        imagePath: state.mProductData[index].image,
                        productName: state.mProductData[index].name,
                        productPrice: state.mProductData[index].price.toString(),
                      );
                    },
                  );
                  }
                  return SizedBox();
                },
              ),
                        );
                      },);

                            },
                            child: popular_category_widget(
                              categoryName: state.mCategory[index].name,
                            ),
                          );
                        },
                      );
                    }

                    return SizedBox();
                  },
                ),
              ),
             
              AppSpecer.hightSpecer(),
              Row(
                children: [
                  Text(
                    "Popular Products",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Spacer(),
                  InkWell(
                    onTap: () {
                      context.read<ProductBloc>().add(FetchProducts());
                      showBottomSheet(context: context, builder: (context) {
                        return Container(
                          // height: 500,
                          padding: EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(25),
                              topRight: Radius.circular(25),
                            ),
                            color: Colors.white,
                          ),
                          

                          child:  BlocBuilder<ProductBloc, ProductState>(
                builder: (context, state) {
                  if (state is ProductLoading) {
                    return Center(child: CircularProgressIndicator());
                  }
                  if (state is ProductError) {
                    return Center(child: Text(state.errorMessage));
                  }
                  if (state is ProductLoaded) {

                     return GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 11,
                      crossAxisSpacing: 11,
                      childAspectRatio: 8 / 9,
                    ),
                    itemCount: state.mProductData.length,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return on_tap_product_card(
                        context,
                        id: state.mProductData[index].id.toString(),
                        imagePath: state.mProductData[index].image,
                        productName: state.mProductData[index].name,
                        productPrice: state.mProductData[index].price.toString(),
                        
                        
                        
                        );
                        
                    },
                  );

                  }
                  return SizedBox();
                  
                },
              ),
                        );
                      },);
                    },
                    child: Text(
                      "See All",
                      style: TextStyle(fontSize: 16, color: Colors.blue),
                    ),
                  ),
                ],
              ),
              AppSpecer.hightSpecer(),
              BlocBuilder<ProductBloc, ProductState>(
                builder: (context, state) {
                  if (state is ProductLoading) {
                    return Center(child: CircularProgressIndicator());
                  }
                  if (state is ProductError) {
                    return Center(child: Text(state.errorMessage));
                  }
                  if (state is ProductLoaded) {

                     return GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 11,
                      crossAxisSpacing: 11,
                      childAspectRatio: 8 / 9,
                    ),
                    itemCount: state.mProductData.length,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return on_tap_product_card(
                        context,
                        id: state.mProductData[index].id.toString(),
                        imagePath: state.mProductData[index].image,
                        productName: state.mProductData[index].name,
                        productPrice: state.mProductData[index].price.toString(),
                        
                        
                        
                        );
                        
                    },
                  );

                  }
                  return SizedBox();
                  
                },
              ),
            ],
          ),
        ),
      ),
      // bottomNavigationBar: BottomNavigationber(),
    );
  }

  InkWell on_tap_product_card(BuildContext context,
  {required String? imagePath,
  required String? productName,
  required String? productPrice,
  required String? id,
  
  }
  ) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(context, AppPageRoute.productDetailsPage,
            arguments: {
              "id": id,
              "image": imagePath,
              "name": productName,
              "price": productPrice,
            });
      },
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Expanded(
                    child: Image.network(
                      // state.allProduct[index].image ??
                      imagePath ??
                      "https://cdn.jhattse.com/resize?width=384&file=images/category/electronics.png&quality=75&type=webp",
                      width: 100,
                      height: 100,
                    ),
                  ),
                  Text(
                    // state.allProduct[index].name ?? "",
                    productName ?? "",
                    style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        // "₹ ${state.allProduct[index].price ?? ""}",
                       productPrice ?? "",
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      mColors.length > 4
                          ? Row(
                              children: List.generate(4, (index) {
                                if (index == 3) {
                                  return Container(
                                    margin: EdgeInsets.only(left: 2),
                                    width: 20,
                                    height: 20,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(color: Colors.grey),
                                    ),
                                    child: Center(
                                      child: Text(
                                        "+${mColors.length - 3}",
                                        style: TextStyle(
                                          fontSize: 11,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ),
                                  );
                                } else {
                                  return Container(
                                    margin: EdgeInsets.only(left: 2),
                                    width: 20,
                                    height: 20,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(color: mColors[index]),
                                    ),
                                    child: Container(
                                      margin: EdgeInsets.all(1),
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: mColors[index],
                                      ),
                                    ),
                                  );
                                }
                              }),
                            )
                          : Row(
                              children: List.generate(mColors.length, (index) {
                                return Container(
                                  margin: EdgeInsets.only(left: 2),
                                  width: 20,
                                  height: 20,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(color: mColors[index]),
                                  ),
                                  child: Container(
                                    margin: EdgeInsets.all(1),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: mColors[index],
                                    ),
                                  ),
                                );
                              }),
                            ),
                    ],
                  ),
                  SizedBox(height: 5),
                ],
              ),
            ),
            Positioned(
              right: 0,
              child: StatefulBuilder(
                builder: (context , ss) {
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.deepOrangeAccent,
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(25),
                        bottomLeft: Radius.circular(11),
                      ),
                    ),
                    width: 45,
                    height: 45,
                    child: Center(
                      child: InkWell(
                        onTap: () {
                          ss(() {
                            isFavorite = !isFavorite;
                          });
                        },
                        child: isFavorite
                            ? Icon(Icons.favorite_border, color: Colors.white) : Icon(Icons.favorite, color: Colors.white),
                        
                      ),
                    ),
                  );
                }
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget popular_category_widget({required String? categoryName}) {
    return Container(
      margin: EdgeInsets.only(right: 15),
      child: Column(
        children: [
          CircleAvatar(
            radius: 35,
            backgroundImage: NetworkImage(
              "https://cdn.jhattse.com/resize?width=384&file=images/category/electronics.png&quality=75&type=webp",
            ),
          ),
          SizedBox(height: 8),
          Text(categoryName ?? "", style: TextStyle(fontSize: 16)),
        ],
      ),
    );
  }

  Container upper_search_section() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10),
      height: 50,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey,
        borderRadius: BorderRadius.circular(25.0),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.search),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 8, top: 8),
            child: VerticalDivider(),
          ),
          Icon(Icons.filter_list_outlined),
        ],
      ),
    );
  }
}
