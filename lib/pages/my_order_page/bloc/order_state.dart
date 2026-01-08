part of 'order_bloc.dart';

@immutable
sealed class OrderState {}

final class OrderInitial extends OrderState {}
final class OrderLoading extends OrderState {}
final class OrderLoaded extends OrderState {
  final List<MyOrderData> orderData;

  OrderLoaded({required this.orderData});
}
final class OrderError extends OrderState {
  final String errorMessage;
  OrderError({required this.errorMessage});
}
