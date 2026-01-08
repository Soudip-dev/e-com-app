part of 'profile_page_bloc.dart';

@immutable
sealed class ProfilePageEvent {}

final class FetchProfileData extends ProfilePageEvent {
  
  FetchProfileData();
}
