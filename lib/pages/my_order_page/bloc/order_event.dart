part of 'order_bloc.dart';

@immutable
sealed class OrderEvent {}

final class FetchOrderData extends OrderEvent {
  final int userId;
  FetchOrderData({required this.userId});
}


