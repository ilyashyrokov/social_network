import 'package:flutter/services.dart';

enum AppInputType { email, password, passwordConfirm, standard, phone }

extension AppInputTypeX on AppInputType {
  String get defaultLabel {
    switch (this) {
      case AppInputType.email:
        return 'E-mail';
      case AppInputType.password:
        return 'Password';
      case AppInputType.phone:
        return 'Phone number';
      case AppInputType.passwordConfirm:
        return 'Password again';
      case AppInputType.standard:
        return '';
    }
  }

  String get defaultHint {
    switch (this) {
      case AppInputType.email:
        return 'Enter your e-mail';
      case AppInputType.password:
        return 'Enter your password';
      case AppInputType.phone:
        return 'Enter your phone number';
      case AppInputType.passwordConfirm:
        return 'Enter your password again';
      case AppInputType.standard:
        return '';
    }
  }

  TextInputType get keyboardType {
    switch (this) {
      case AppInputType.email:
        return TextInputType.emailAddress;
      case AppInputType.phone:
        return TextInputType.phone;
      case AppInputType.password:
      case AppInputType.passwordConfirm:
      case AppInputType.standard:
        return TextInputType.text;
    }
  }
}
