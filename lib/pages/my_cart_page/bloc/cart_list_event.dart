part of 'cart_list_bloc.dart';

@immutable
sealed class CartListEvent {}

final class FetchCartList extends CartListEvent {
  
}


final class RemoveCartItem extends CartListEvent {
  final int cartItemId;

  RemoveCartItem({required this.cartItemId});
}

final class DecrementQuantityCartItem extends CartListEvent {
  final int userId;
  final int productId;
  final int quantity;

  DecrementQuantityCartItem({
    required this.userId,
    required this.productId,
    required this.quantity,
  });

}


final class CreateOrder extends CartListEvent {
  
  final int userId;
  final int productId;
  final int status;
  CreateOrder({required this.userId, required this.productId, required this.status});
}
