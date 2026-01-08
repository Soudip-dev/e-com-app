part of 'add_to_cart_bloc.dart';

@immutable
sealed class AddToCartState {}

final class AddToCartInitial extends AddToCartState {}
final class AddToCartLoading extends AddToCartState {}
final class AddToCartSuccess extends AddToCartState {
  final String message;

  AddToCartSuccess({required this.message});
}
final class AddToCartError extends AddToCartState {
  final String errorMessage;

  AddToCartError({required this.errorMessage});
}
