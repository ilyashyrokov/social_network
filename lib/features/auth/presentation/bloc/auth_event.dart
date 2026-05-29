part of 'auth_bloc.dart';

abstract class AuthEvent {}

class AuthCheckStatusRequested extends AuthEvent {}

class AuthLoginRequested extends AuthEvent {
  final String email;
  final String password;

  AuthLoginRequested({required this.email, required this.password});
}

class AuthRegistrationRequested extends AuthEvent {
  final String email;
  final String password;
  final String passwordConfirm;

  AuthRegistrationRequested({
    required this.email,
    required this.password,
    required this.passwordConfirm,
  });
}

class AuthLogoutRequested extends AuthEvent {}

class AuthUserUpdated extends AuthEvent {
  final Query$userMe$userMe user;

  AuthUserUpdated(this.user);
}
