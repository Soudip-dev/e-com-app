import 'package:bloc/bloc.dart';
import 'package:e_commerce_app/core/app_constants/app_constants.dart';
import 'package:e_commerce_app/core/app_constants/app_urls.dart';
import 'package:e_commerce_app/core/services/api_services/api_services.dart';
import 'package:e_commerce_app/pages/auth_page/user_model/user_model.dart';
import 'package:meta/meta.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'user_event.dart';
part 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  APIService apiService;

  UserBloc({required this.apiService}) : super(UserInitial()) {

    on<RegisterUserEvent>((event, emit)async {
      emit(UserLoading());

      try {
        var response = await apiService.postAPI(
          url: AppUrls.sign_up_url,
          mBody: event.mUser.toJson(),
          // {
          //   AppConstants.keyName : event.mUser.name,
          //   AppConstants.keyEmail : event.mUser.email,
          //   AppConstants.keyPassword : event.mUser.password,
          //   AppConstants.keyMobileNo : event.mUser.mobileNo,
          // },
          isLoginRegister: true,
        );
        print("Register Response: $response");

        if(response != null){
          emit(UserLoaded( msg: response['message']));
        } else {
          emit(UserError(   message: response['message'] ?? "Registration Failed"));
        }
      } catch (e) {
        emit(UserError(message:  e.toString()));
      }
      
     
      
    });
    on<LoginUserEvent>((event, emit) async {
      emit(UserLoading());

      try {
        var response = await apiService.postAPI(

          url: AppUrls.login_url,
          mBody: {
            AppConstants.keyEmail : event.userEmail,
            AppConstants.keyPassword : event.userPassword,
          },
          // isLoginRegister: true,
        );

        if(response['status']){
          emit(UserLoaded( msg: response['message']));
          SharedPreferences pref = await SharedPreferences.getInstance();
          await pref.setString( AppConstants.prefUserToken, response['tokan'] ?? "");
        } else {
          emit(UserError(message: response['message'] ?? "Login Failed"));
        }
      } catch (e) {
        emit(UserError(message:  e.toString()));
      }
      
    });
  }
}
