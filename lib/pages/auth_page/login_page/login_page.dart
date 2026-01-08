import 'package:e_commerce_app/core/app_constants/app_constants.dart';
import 'package:e_commerce_app/core/app_page_route/app_page_route.dart';
import 'package:e_commerce_app/core/global_widgets/app_elevatedbutton/app_eleveted_botton.dart';
import 'package:e_commerce_app/core/global_widgets/app_textfieldwidget/app_textfildwidget.dart';
import 'package:e_commerce_app/core/utils/app_colors.dart';

import 'package:e_commerce_app/core/utils/app_specer.dart';
import 'package:e_commerce_app/pages/auth_page/bloc/bloc/user_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginPage extends StatelessWidget {
   LoginPage({super.key});

   
 TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool isPassword = true;
  bool isLogin = false;
  bool isLoading = false;
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      

       body: Container(
        height: double.infinity,
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 15),
        
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              
              AppTextfildWidget(
                hintText: "Enter Email",
                 controller: emailController, 
                  validator: (value) {
                         if(value == null || value.isEmpty){
                          return "Please Enter Your Name";
                         }else{
                          return null;
                         }
                       }, 
                 isPassword: false,
                 prefixIcon: Icon(Icons.email),
                 keyboardType:   TextInputType.emailAddress, ),
                 AppSpecer.hightSpecer(),
                 StatefulBuilder(
                   builder: (context, ss) {
                     return AppTextfildWidget(
                                   hintText: "Enter Password",
                     controller: passwordController, 
                      validator: (value) {
                         if(value == null || value.isEmpty){
                          return "Please Enter Valid Password";
                         }else{
                          return null;
                         }
                       }, 
                     isPassword: isPassword,
                     suffixIcon: InkWell(
                      onTap: (){
                        isPassword = !isPassword;
                        ss(() {
                          
                        },);
                      },
                      child: isPassword ? Icon(Icons.visibility_off): Icon(Icons.remove_red_eye)),
                     prefixIcon: Icon(Icons.lock),
                     keyboardType:   TextInputType.visiblePassword, );
                   }
                 ),
                 AppSpecer.hightSpecer(),
                 Column(children: [
                  BlocConsumer<UserBloc, UserState>(
                      listenWhen: (prev, curr){
                      // return isLogin;
                      return prev != curr;
                      },
                      buildWhen: (prev, curr){
                      // return isLogin;
                      return prev != curr;
                      },
                     listener: (context, state) {
                    if( state is UserLoading){
                      isLoading = true;

                      Container(
                        width: double.infinity,
                        height: double.infinity,
                        color: Colors.black12,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            CircularProgressIndicator(
                              color: AppColors.primaryColor,
                              strokeWidth: 2,
                            ),
                            AppSpecer.hightSpecer(20),
                            Text("Please Wait...")

                        ],),
                      );

                    }
                    if(state is UserLoaded){
                       isLoading = false;
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(state.msg), backgroundColor: Colors.green,));
                    
                     
                        Navigator.pushReplacementNamed(context, AppPageRoute.bottomNavigationber);

                    }
                    if(state is UserError){
                      isLoading = false;
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(state.message),
                     backgroundColor: Colors.red,),
                     );
                    

                    }
                  },builder: (context, state) {
                    return  AppElevetedButton(text: "Login", onPressed:(){
                    if(_formKey.currentState!.validate()){
                      
                      context.read<UserBloc>().add(LoginUserEvent(
                        userEmail: emailController.text.toString(),
                         userPassword: passwordController.text.toString()
                         ));
                      
                  
                    }
                  });
                  },),
                 
                  AppSpecer.hightSpecer(50),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
             Text("Don't have an account?",
            //  style: AppFonts.appNormalFont25(color: Colors.black,fontSize: 15),
             ),
             AppSpecer.widthSpecer(5),
             InkWell(
              onTap: (){
                isLogin = false;
                Navigator.pushNamed(context, AppPageRoute.signupPageRoute);
              },
              child: Text("Create Account",
              
              style: TextStyle(fontSize: 15,color: Colors.blue,fontWeight: FontWeight.bold),
              ))
                  ],),
                 
                  // AppElevetedButton(text: "Signup", onPressed: (){
                    
                  // })
                 ],)
          
          ],),
        ),
      ),
   
    );
  }
}