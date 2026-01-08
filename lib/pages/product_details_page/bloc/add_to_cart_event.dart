part of 'add_to_cart_bloc.dart';

@immutable
sealed class AddToCartEvent {}
final class AddToCart extends AddToCartEvent{

final int userId;
  final int productId;
  final int quantity;

  AddToCart({required this.userId, required this.productId, required this.quantity});
}

