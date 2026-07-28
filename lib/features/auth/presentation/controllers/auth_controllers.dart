import 'package:flutter/material.dart';

class AuthControllers {
  final TextEditingController email;
  final TextEditingController password;
  final TextEditingController? confirmPassword;

  AuthControllers({
    required this.email,
    required this.password,
    this.confirmPassword,
  });

  void dispose() {
    email.dispose();
    password.dispose();
    confirmPassword?.dispose();
  }

  factory AuthControllers.forLogin() {
    return AuthControllers(
      email: TextEditingController(),
      password: TextEditingController(),
      confirmPassword: null,
    );
  }

  factory AuthControllers.forRegistration() {
    return AuthControllers(
      email: TextEditingController(),
      password: TextEditingController(),
      confirmPassword: TextEditingController(),
    );
  }
}
