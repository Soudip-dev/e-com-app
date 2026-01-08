part of 'product_bloc.dart';

@immutable
sealed class ProductState {}

final class ProductInitial extends ProductState {}
final class ProductLoading extends ProductState {}
final class ProductLoaded extends ProductState {
  final List<ProductData> mProductData;
  ProductLoaded({required this.mProductData});
}
final class ProductError extends ProductState {
  final String errorMessage;
  ProductError({required this.errorMessage});
}
