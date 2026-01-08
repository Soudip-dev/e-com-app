part of 'profile_page_bloc.dart';

@immutable
sealed class ProfilePageState {}

final class ProfilePageInitial extends ProfilePageState {}
final class ProfilePageLoading extends ProfilePageState {}
final class ProfilePageLoaded extends ProfilePageState {
  final ProfileData profileData;

  ProfilePageLoaded({required this.profileData});
}

final class ProfilePageError extends ProfilePageState {
  final String errorMessage;

  ProfilePageError({required this.errorMessage});
}
