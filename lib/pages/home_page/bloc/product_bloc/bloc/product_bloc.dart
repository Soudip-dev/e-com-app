import 'package:bloc/bloc.dart';
import 'package:e_commerce_app/core/app_constants/app_urls.dart';
import 'package:e_commerce_app/core/services/api_services/api_services.dart';
import 'package:e_commerce_app/pages/home_page/data_model/product_list_model.dart';
import 'package:meta/meta.dart';

part 'product_event.dart';
part 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  APIService apiService;
  ProductBloc({required this.apiService}) : super(ProductInitial()) {
    on<FetchProducts>((event, emit) async {
      emit(ProductLoading());


      try{

        var response = await apiService.postAPI(url: AppUrls.product_url,
         mBody: event.categoryId != null ? {
          "category_id": event.categoryId
         } : {}
        );
        if(response["status"]){
          List<ProductData> mProducts = [];
          List<dynamic> data = response["data"];
          print("product data: $data");

          for(Map<String, dynamic> eachMap in data){
            mProducts.add(ProductData.fromJson(eachMap));
          }

          emit(ProductLoaded(mProductData: mProducts));
          
        } else {
          emit(ProductError(errorMessage: response["message"]));
        }

      } catch (e){
        emit(ProductError(errorMessage: e.toString()));
      }
      
    });
  }
}
