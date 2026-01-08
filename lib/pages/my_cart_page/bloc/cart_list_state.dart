part of 'cart_list_bloc.dart';

@immutable
sealed class CartListState {}

final class CartListInitial extends CartListState {}
final class CartListLoading extends CartListState {}
final class CartListLoaded extends CartListState {
  final List<MyCartData> cartItems;
  final int ?subTotal;
  CartListLoaded({required this.cartItems,  this.subTotal});
}
final class CartListError extends CartListState {
  final String errorMessage;
  CartListError({required this.errorMessage});
}



final class CartItemRemoveLoading extends CartListState {}

final class CartItemRemoved extends CartListState {
  final String message;
  CartItemRemoved({required this.message});
}


final class CartItemRemoveError extends CartListState {
  final String errorMessage;
  CartItemRemoveError({required this.errorMessage});
}




final class DecrementQuantityLoading extends CartListState{}

final class DecrementQuantitySuccess extends CartListState{
  final String message;
  DecrementQuantitySuccess({required this.message});
}

final class DecrementQuantityError extends CartListState{
  final String errorMessage;
  DecrementQuantityError({required this.errorMessage});
}

// >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
final class OrderCreateLoading extends CartListState{}
 
final class OrderCreated extends CartListState {
  final String message;
  OrderCreated({required this.message});
}

final class OrderCreateError extends CartListState {
  final String errorMessage;
  OrderCreateError({required this.errorMessage});
}



