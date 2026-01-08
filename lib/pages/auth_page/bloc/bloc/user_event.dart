part of 'user_bloc.dart';

@immutable
sealed class UserEvent {}

final class RegisterUserEvent extends UserEvent {
  final UserModel mUser;
  RegisterUserEvent({required this.mUser});
}

final class LoginUserEvent extends UserEvent {
  final String userEmail;
  final String userPassword;
  LoginUserEvent({required this.userEmail, required this.userPassword});
}


