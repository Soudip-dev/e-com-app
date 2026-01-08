part of 'category_bloc.dart';

@immutable
sealed class CategoryState {}

final class CategoryInitial extends CategoryState {}
final class CategoryLoading extends CategoryState {}
final class CategoryLoaded extends CategoryState {
  final List<CategoryData> mCategory;
  CategoryLoaded({required this.mCategory});
}
final class CategoryError extends CategoryState {
  final String errorMessage;
  CategoryError({required this.errorMessage});
}
