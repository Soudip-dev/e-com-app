import 'package:bloc/bloc.dart';
import 'package:e_commerce_app/core/app_constants/app_urls.dart';
import 'package:e_commerce_app/core/services/api_services/api_services.dart';
import 'package:e_commerce_app/pages/my_profile_page/data_model/profile_data_model.dart';
import 'package:meta/meta.dart';

part 'profile_page_event.dart';
part 'profile_page_state.dart';

class ProfilePageBloc extends Bloc<ProfilePageEvent, ProfilePageState> {

  APIService apiService;
  ProfilePageBloc({required this.apiService}) : super(ProfilePageInitial()) {
    on<FetchProfileData>((event, emit) async {
      emit(ProfilePageLoading());

      try {
        var response = await apiService.postAPI(
          url: AppUrls.profile_url,
          // mBody: {
          //   "user_id": event.userId
          // }
        );
  print("profile response: $response");
        if(response["status"]){
          var data = response["data"];
          ProfileData profileData = ProfileData.fromJson(data);
          emit(ProfilePageLoaded(profileData: profileData));
        } else {
          emit(ProfilePageError(errorMessage: response["message"]));
        }

      } catch (e) {
        emit(ProfilePageError(errorMessage: e.toString()));
      }
      
    });
  }
}
