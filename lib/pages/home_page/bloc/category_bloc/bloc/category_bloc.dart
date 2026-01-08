import 'package:bloc/bloc.dart';
import 'package:e_commerce_app/core/app_constants/app_urls.dart';
import 'package:e_commerce_app/core/services/api_services/api_services.dart';
import 'package:e_commerce_app/pages/home_page/data_model/product_category_model.dart';
import 'package:flutter/foundation.dart';
import 'package:meta/meta.dart';

part 'category_event.dart';
part 'category_state.dart';

class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  APIService apiService;
  CategoryBloc({required this.apiService}) : super(CategoryInitial()) {
    on<FetchCategories>((event, emit)async {
      emit(CategoryLoading());

       try {
            
        var responseBody = await apiService.getAPI(url: AppUrls.cat_url);
        if(responseBody["status"]){
          print(responseBody["data"]);
          List<dynamic> mCatMap = responseBody["data"];
          List<CategoryData> mCatModel = [];

          for(Map<String, dynamic> eachMap in mCatMap){
            mCatModel.add(CategoryData.fromJson(eachMap));
          }

          emit(CategoryLoaded(mCategory: mCatModel));


        } else {
          emit(CategoryError(errorMessage: responseBody["message"]));
        }


      } catch (e) {
        emit(CategoryError(errorMessage: e.toString()));
      }
      
      
    });
  }
}
