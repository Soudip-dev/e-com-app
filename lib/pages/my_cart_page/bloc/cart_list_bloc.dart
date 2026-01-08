import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:e_commerce_app/core/app_constants/app_urls.dart';
import 'package:e_commerce_app/core/services/api_services/api_services.dart';
import 'package:e_commerce_app/pages/my_cart_page/data_model/my_cart_data_model.dart';
import 'package:meta/meta.dart';

part 'cart_list_event.dart';
part 'cart_list_state.dart';

class CartListBloc extends Bloc<CartListEvent, CartListState> {
  APIService apiService;
  CartListBloc({required this.apiService}) : super(CartListInitial()) {
    on<FetchCartList>((event, emit) async{
      emit(CartListLoading());
      try {
        final response = await apiService.getAPI(
          url: AppUrls.cart_list_url,
          
          
           );
           print("cart list response: ${response["data"]}");

            if(response["status"]){
              int subTotal = 0;
              List<int> allPrice = [];
              List<int>  allQuantity = [];
              
          List<MyCartData> mCart = [];
          List<dynamic> data = response["data"];
          

          for(Map<String, dynamic> eachMap in data){
            mCart.add(MyCartData.fromJson(eachMap));
            allPrice.add(int.parse(eachMap["price"].toString()));
            allQuantity.add(int.parse(eachMap["quantity"].toString()));

          }
           
         subTotal = List.generate(allPrice.length, (i) => allPrice[i] * allQuantity[i])
    .reduce((x, y) => x + y);

          emit(CartListLoaded(cartItems: mCart, subTotal: subTotal));
           


         
          
        } else {
          emit(CartListError(errorMessage: response["message"]));
        }
        
        
      } catch (e) {
        emit(CartListError(errorMessage: e.toString()));
      }
    });



    on<RemoveCartItem>((event, emit) async {
      emit(CartItemRemoveLoading());
      try {
        final response = await apiService.postAPI(
          url: AppUrls.delete_cart_item_url,
          mBody: {
            "cart_id": event.cartItemId
          }
        );
        print("delete cart item response: $response");
        if(response['status']){
          emit(CartItemRemoved(message: response['message']));
        } else {
          emit(CartItemRemoveError(errorMessage: response['message']));
        }

        
      } catch (e) {
        emit(CartItemRemoveError(errorMessage: e.toString()));
      }
    });


    on<DecrementQuantityCartItem>((event, emit) async {
      emit(DecrementQuantityLoading());
      
      try{
        final response = await apiService.postAPI(
          url: AppUrls.decrement_quantity,
          mBody: {
            "cart_id": event.userId,
            "product_id": event.productId,
            "quantity": event.quantity
          }
          );
          print("decrement quantity response: $response");
          if(response['status']){
            emit(DecrementQuantitySuccess(message: response['message']));
          } else {
            emit(DecrementQuantityError(errorMessage: response['message']));
          }

      }catch(e){
        emit(DecrementQuantityError(errorMessage: e.toString()));
      
      }
    });



    
    on<CreateOrder>((event, emit) async {
      emit(OrderCreateLoading());
      try {
        final response = await apiService.postAPI(
          url: AppUrls.create_order_url,
          mBody: {
    "user_id":event.userId,
    "product_id":event.productId,
    "status":event.status
}
        );

        if(response['status']){
          emit(OrderCreated(message: response['message']));
        } else {
          emit(OrderCreateError(errorMessage: response['message']));
        }

        
      } catch (e) {
        emit(OrderCreateError(errorMessage: e.toString()));
      }
    });






  }
}
