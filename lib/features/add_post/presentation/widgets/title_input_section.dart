import 'package:flutter/material.dart';
import 'package:social_network/core/enums/app_input_type.dart';
import 'package:social_network/core/ui/inputs/app_input.dart';

class TitleInputSection extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<bool> onValidated;

  const TitleInputSection({
    super.key,
    required this.controller,
    required this.onValidated,
  });

  @override
  Widget build(BuildContext context) {
    return AppInput(
      controller: controller,
      type: AppInputType.standard,
      labelText: 'Title',
      hintText: 'Enter title of post',
      showValidation: false,
      onValidated: onValidated,
    );
  }
}
