import 'package:flutter/material.dart';

class ProfileControllers {
  late final TextEditingController firstName;
  late final TextEditingController lastName;
  late final TextEditingController surname;
  late final TextEditingController birthday;
  late final TextEditingController email;
  late final TextEditingController phone;
  late final TextEditingController country;

  ProfileControllers({
    String? firstNameVal,
    String? lastNameVal,
    String? surnameVal,
    String? birthdayVal,
    String? emailVal,
    String? phoneVal,
    String? countryVal,
  }) {
    firstName = TextEditingController(text: firstNameVal ?? '');
    lastName = TextEditingController(text: lastNameVal ?? '');
    surname = TextEditingController(text: surnameVal ?? '');
    birthday = TextEditingController(text: birthdayVal ?? '');
    email = TextEditingController(text: emailVal ?? '');
    phone = TextEditingController(text: phoneVal ?? '');
    country = TextEditingController(text: countryVal ?? '');
  }

  void dispose() {
    firstName.dispose();
    lastName.dispose();
    surname.dispose();
    birthday.dispose();
    email.dispose();
    phone.dispose();
    country.dispose();
  }
}
