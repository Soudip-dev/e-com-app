import 'package:bloc/bloc.dart';
import 'package:e_commerce_app/core/app_constants/app_urls.dart';
import 'package:e_commerce_app/core/services/api_services/api_services.dart';
import 'package:e_commerce_app/pages/my_order_page/data_model/my_order_data_model.dart';
import 'package:meta/meta.dart';

part 'order_event.dart';
part 'order_state.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  APIService apiService;
  OrderBloc({required this.apiService}) : super(OrderInitial()) {
    on<FetchOrderData>((event, emit) async {
      emit(OrderLoading());
      try {
        final response = await apiService.postAPI(
          url: AppUrls.order_list_url,
          mBody: {
            "user_id": event.userId
          }
        );
    if(response['status']){
    List<MyOrderData> mOrders = [];
          List<dynamic> data = response['orders'];

          for(Map<String, dynamic> eachMap in data){
            mOrders.add(MyOrderData.fromJson(eachMap));
          }

          emit(OrderLoaded(orderData: mOrders));
        } else {
          emit(OrderError(errorMessage: response['message']));
        }

        
      } catch (e) {
        emit(OrderError(errorMessage: e.toString()));
      }
    });



  }


 

  
    
}


 