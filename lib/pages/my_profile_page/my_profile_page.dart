import 'package:e_commerce_app/core/app_constants/app_constants.dart';
import 'package:e_commerce_app/core/app_page_route/app_page_route.dart';
import 'package:e_commerce_app/core/utils/app_specer.dart';
import 'package:e_commerce_app/pages/my_profile_page/bloc/profile_page_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MyProfilePage extends StatefulWidget {
  const MyProfilePage({super.key});

  @override
  State<MyProfilePage> createState() => _MyProfilePageState();
}

class _MyProfilePageState extends State<MyProfilePage> {
  @override
  void initState() {
    BlocProvider.of<ProfilePageBloc>(context).add(FetchProfileData());
     

    super.initState();
  }
  
  

 
  
  @override
  Widget build(BuildContext context) {

   
    
    
    
    
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
             BlocBuilder<ProfilePageBloc, ProfilePageState>(
                builder: (context, state) {
                 
                  if (state is ProfilePageLoading) {
                    return CircularProgressIndicator();
                  }
                  if (state is ProfilePageError) {
                    return Text("Error: ${state.errorMessage}");
                  }
                  if (state is ProfilePageLoaded) {
                    
                    
                    SharedPreferences.getInstance().then((prefs) {
                      prefs.setString(AppConstants.prefUserName, state.profileData.name.toString()[0]);
                      prefs.setString(AppConstants.prefUserId, state.profileData.id.toString());
                    });
                  return Column(
                    children: [

                       CircleAvatar(
                radius: 50,
                child: Text(
                  state.profileData.name.toString()[0].toString().toUpperCase() ,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 70,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
                // backgroundImage: NetworkImage(
                //   "https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8cHJvZmlsZSUyMHBpY3R1cmV8ZW58MHx8MHx8fDA%3D&w=1000&q=80",
                // ),
              ),
              SizedBox(height: 20),
              
                      Container(
                        width: MediaQuery.of(context).size.width,
                      
                        // height: 150,
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: Colors.grey, width: 0.3),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  state.profileData.name.toString(),
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.black,
                                  ),
                                ),
                                SizedBox(width: 10),
                                Icon(Icons.edit, color: Colors.blue),
                              ],
                            ),
                            Divider(),
                            SizedBox(height: 10),
                            user_info_card(
                              hName: "Email: ",
                              name: state.profileData.email.toString(),
                            ),
                            user_info_card(
                              hName: "Phone: ",
                              name: state.profileData.mobileNo.toString() ,
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                }
                  return SizedBox();
                },
              ),

              AppSpecer.hightSpecer(),
              option_card(
                name: "My Orders",
                icon: Icons.shopping_bag_outlined,
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    AppPageRoute.myOrderPageRoute,
                  );
                },
              ),
              AppSpecer.hightSpecer(),
              option_card(
                name: "Shipping Address",
                icon: Icons.location_on_outlined,
                onTap: () {},
              ),
              AppSpecer.hightSpecer(),
              option_card(
                name: "Term & Privacy Policy",
                icon: Icons.privacy_tip_outlined,
                onTap: () {},
              ),
              AppSpecer.hightSpecer(),
              option_card(
                name: "Settings",
                icon: Icons.settings_outlined,
                onTap: () {},
              ),
              AppSpecer.hightSpecer(),

              option_card(
                name: "Logout",
                icon: Icons.logout_outlined,
                color: Colors.red,
                onTap: () {
                  
                   
 showDialog<void>(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text("Logout"),
                        content: Text("Are you sure you want to logout?"),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: Text("Cancel"),
                          ),
                          TextButton(
                            onPressed: ()async {
                      SharedPreferences prefs = await SharedPreferences.getInstance();


                              prefs.remove(AppConstants.prefUserToken);
                                prefs.remove(AppConstants.prefUserId);
                                prefs.remove(AppConstants.prefUserName);
                                prefs.clear();
                              Navigator.pop(context);
                              Navigator.pushNamed(
                                context,
                                AppPageRoute.loginPageRoute,
                              );
                            },
                            child: Text("Logout"),
                          ),
                        ],
                      ),
                    );
               
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  ListTile option_card({
    required String name,
    required IconData icon,
    required Function() onTap,
    Color color = Colors.black,
  }) {
    return ListTile(
      onTap: onTap,
      contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      tileColor: Colors.grey[100],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      title: Row(
        children: [
          Row(
            children: [
              Icon(icon, color: color),
              SizedBox(width: 10),
              Text(
                name,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: color,
                ),
              ),
            ],
          ),
          Spacer(),
          Icon(Icons.arrow_forward_ios,color: color, size: 16),
        ],
      ),
    );
  }

  Container user_info_card({
    required String hName, 
    required String name,
    
    
    }) {
    return Container(
      padding: EdgeInsets.all(12),
      margin: EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        // border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                hName,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.grey,
                ),
              ),
              Text(
                name,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
            ],
          ),
          SizedBox(width: 10),
          Icon(Icons.edit, color: Colors.blue),
        ],
      ),
    );
  }
}
