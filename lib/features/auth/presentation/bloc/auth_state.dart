part of 'auth_bloc.dart';

abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthAuthenticated extends AuthState {
  final String token;
  final Query$userMe$userMe? user;

  AuthAuthenticated(this.token, {this.user});
}

class AuthRegistered extends AuthAuthenticated {
  AuthRegistered(super.token, {super.user});
}

class AuthUnauthenticated extends AuthState {}

class AuthFailure extends AuthState {
  final String message;

  AuthFailure(this.message);
}
