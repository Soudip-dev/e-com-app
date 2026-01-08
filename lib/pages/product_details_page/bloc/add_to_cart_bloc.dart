import 'package:bloc/bloc.dart';
import 'package:e_commerce_app/core/app_constants/app_urls.dart';
import 'package:e_commerce_app/core/services/api_services/api_services.dart';
import 'package:meta/meta.dart';

part 'add_to_cart_event.dart';
part 'add_to_cart_state.dart';

class AddToCartBloc extends Bloc<AddToCartEvent, AddToCartState> {
  APIService apiService;
  AddToCartBloc({required this.apiService}) : super(AddToCartInitial()) {
    on<AddToCart>((event, emit) async {
      emit(AddToCartLoading());
      try {
   
      final response = await apiService.postAPI(
        url:AppUrls.add_to_cart_url,
        mBody: {
    "user_id":event.userId,
    "product_id":event.productId,
    "quantity":event.quantity}
      );
      print("add to cart response: $response");
      if(response['status']){
        emit(AddToCartSuccess(message: response['message']));
      } else {
        emit(AddToCartError(errorMessage: response['message']));
      }


        
      } catch (e) {
        emit(AddToCartError(errorMessage: e.toString()));
      }
      
    });
  }
}
